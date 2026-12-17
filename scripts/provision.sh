#!/bin/bash
set -euxo pipefail

# Runs as the `exec` resource in sandbox.hcl, as root, against the privileged
# container, as part of creating the sandbox. It replaces the track's
# track_scripts/setup-workstation. A non-zero exit fails sandbox creation.
#
# Differences from the track's script:
#   - no wait for /opt/instruqt/bootstrap/host-bootstrap-completed (that is a
#     track-VM marker; an exec only runs once the container is up)
#   - no systemd, so dockerd is started by hand
#   - the lab's files/ is mounted at /opt/lab/files rather than written out
#     from heredocs

export DEBIAN_FRONTEND=noninteractive

echo "==> lab files mounted at /opt/lab/files"
ls -laR /opt/lab/files 2>&1 || echo "WARNING: /opt/lab/files is missing"

echo "==> /dev/kvm check"
# sbx runs sandboxes as microVMs, so /dev/kvm must be reachable. The track
# skipped the sbx install when it was missing; here that is a hard failure so
# it shows up as a sandbox creation error instead of a lab that can't run sbx.
if [ ! -e /dev/kvm ]; then
  echo "ERROR: /dev/kvm is missing - the container must be privileged and the host must support nested KVM." >&2
  exit 1
fi
ls -la /dev/kvm

echo "==> creating the demo user"
# Done first so the account the terminal attaches as (tabs.hcl) exists early.
# sbx refuses to run as root, so the demo runs as a regular user.
useradd -m -s /bin/bash demo
chmod 755 /home/demo
groupadd -f docker
groupadd -f kvm
usermod -aG docker,kvm demo

# Write shell history after every command (not just on exit) so the lab's
# task checks (tasks.hcl) can see which commands the learner has run.
cat >> /home/demo/.bashrc <<'EOF'

# Lab task checks read ~/.bash_history, so flush it after every command.
shopt -s histappend
export PROMPT_COMMAND='history -a'
EOF
# No sudo: ubuntu:24.04 doesn't ship it and nothing in the demo calls it
# (provisioning runs as root). The track's NOPASSWD sudoers drop-in is dropped
# for the same reason - see aig-demo-se/scripts/provision.sh.

echo "==> network"
cat /etc/resolv.conf 2>&1 || true
for host in security.ubuntu.com download.docker.com github.com; do
  getent hosts "$host" 2>&1 || echo "    WARNING: cannot resolve $host"
  if timeout 10 bash -c "exec 3<>/dev/tcp/$host/443" 2>/dev/null; then
    echo "    tcp/443 to $host: ok"
  else
    echo "    WARNING: tcp/443 to $host failed or timed out"
  fi
done

# Serve all of apt from security.ubuntu.com: archive.ubuntu.com round-robins
# to IPs that black-hole traffic from this network and made `apt-get update`
# take 8+ minutes in aig-demo-se. security.ubuntu.com mirrors the whole
# archive. Capped timeouts make an unreachable mirror fail fast.
cat > /etc/apt/sources.list.d/ubuntu.sources <<'EOF'
Types: deb
URIs: http://security.ubuntu.com/ubuntu/
Suites: noble noble-updates noble-security
Components: main restricted universe multiverse
Signed-By: /usr/share/keyrings/ubuntu-archive-keyring.gpg
EOF
: > /etc/apt/sources.list
cat > /etc/apt/apt.conf.d/99-lab <<'EOF'
Acquire::Retries "3";
Acquire::http::Timeout "20";
Acquire::https::Timeout "20";
EOF

echo "==> base packages"
apt-get update
# Track's list (git curl ca-certificates cpu-checker bash-completion), minus
# tmux (a Labs terminal tab is a single persistent session), plus iptables
# for dockerd.
apt-get install -y git curl ca-certificates cpu-checker bash-completion iptables \
  python3 python3-venv

echo "==> installing Docker Engine"
# The track installed sbx only, with no Docker Engine. In a container, sbx
# (like aig-demo-se) wants a Docker daemon: it carries an
# ensureDockerdInContainer routine that starts dockerd when nothing answers.
# Installing the Engine up front and starting it here follows the pattern
# aig-demo-se already proves works. The convenience script also configures
# Docker's apt repository, which docker-sbx is installed from below.
# Its final systemd step can't work in a container, hence `|| true` plus the
# explicit check that the binaries landed.
curl -fsSL https://get.docker.com | sh || true
command -v dockerd >/dev/null || {
  echo "ERROR: dockerd was not installed" >&2
  exit 1
}

# Kit builds go through BuildKit's OCI exporter, which the Engine's default
# "docker" storage driver can't produce unless the containerd image store is
# enabled.
mkdir -p /etc/docker
cat > /etc/docker/daemon.json <<'EOF'
{
  "features": {
    "containerd-snapshotter": true
  }
}
EOF

echo "==> starting dockerd"
echo "    /var/lib/docker filesystem: $(stat -f -c %T /var/lib/docker 2>&1)"
# setsid + nohup so the daemon outlives this exec.
setsid nohup dockerd >/var/log/dockerd.log 2>&1 </dev/null &

for _ in $(seq 1 60); do
  docker info >/dev/null 2>&1 && break
  sleep 1
done
docker info >/dev/null 2>&1 || {
  echo "ERROR: dockerd did not become ready; see /var/log/dockerd.log" >&2
  tail -50 /var/log/dockerd.log >&2 || true
  exit 1
}

echo "==> installing Docker Sandboxes (sbx) from Docker's apt repository"
# Same install as the track: the `docker-sbx` package from Docker's apt repo
# (already configured by get.docker.com above; REPO_ONLY=1 would add the repo
# without installing the Engine). Unpinned, so this tracks the latest release.
apt-get update
apt-get install -y docker-sbx
sbx version

# Shell completion for sbx, loaded by every interactive shell.
sbx completion bash > /etc/bash_completion.d/sbx

# Reclaim what we can.
apt-get clean
rm -rf /var/lib/apt/lists/*

echo "==> granting access to /dev/kvm and the Docker socket"
# Group membership alone doesn't reach either node from the terminal session
# (see tabs.hcl), so open them directly. The track did `chgrp kvm` + `chmod
# 660`, which relied on the session carrying the kvm group.
chgrp kvm /dev/kvm || true
chmod 0666 /dev/kvm || true
chmod 0666 /var/run/docker.sock 2>/dev/null || true

echo "==> demo REST API and MCP server"
# A dummy REST API (port 8001, Swagger UI at /) and an MCP server in front of it
# (http://127.0.0.1:8000/mcp), used by the MCP Server chapter. Neither has any
# authentication. Both run as the demo user in the background, like dockerd
# above. A failure here is logged but doesn't fail the whole lab, since only the
# MCP chapter needs it.
mkdir -p /opt/demo-api
cp -a /opt/lab/files/demo-api/. /opt/demo-api/
python3 -m venv /opt/demo-api/venv
/opt/demo-api/venv/bin/pip install --quiet -r /opt/demo-api/requirements.txt

cat > /usr/local/bin/start-demo-services <<'EOF'
#!/bin/bash
cd /opt/demo-api
setsid nohup venv/bin/uvicorn api:app --host 0.0.0.0 --port 8001 \
  >"$HOME/demo-api.log" 2>&1 </dev/null &
setsid nohup venv/bin/python mcp_server.py \
  >"$HOME/demo-mcp.log" 2>&1 </dev/null &
EOF
chmod 755 /usr/local/bin/start-demo-services
su - demo -c start-demo-services

# The MCP server has no /health route, so any HTTP answer from /mcp (even a 4xx
# for a plain GET) means it is listening.
for _ in $(seq 1 30); do
  curl -fsS http://127.0.0.1:8001/health >/dev/null 2>&1 \
    && curl -s -o /dev/null http://127.0.0.1:8000/mcp && break
  sleep 1
done
if curl -fsS http://127.0.0.1:8001/health >/dev/null 2>&1; then
  echo "    demo REST API is up on :8001"
else
  echo "    WARNING: demo REST API did not start; see /home/demo/demo-api.log" >&2
  tail -20 /home/demo/demo-api.log >&2 || true
fi
if curl -s -o /dev/null http://127.0.0.1:8000/mcp; then
  echo "    demo MCP server is up on :8000/mcp"
else
  echo "    WARNING: demo MCP server did not start; see /home/demo/demo-mcp.log" >&2
  tail -20 /home/demo/demo-mcp.log >&2 || true
fi

echo "==> writing the demo project"
# files/ is mounted read-only; copy it rather than bind-mounting, since sbx
# bind-mounts ~/sbx-demo-smo into sandboxes and git needs a writable repo.
cp -a /opt/lab/files/sbx-demo-smo /home/demo/sbx-demo-smo
chown -R demo:demo /home/demo/sbx-demo-smo

# Committed in git, as in the track. `su -` (not sudo, which isn't installed).
su - demo -s /bin/bash -c '
  set -euxo pipefail
  cd ~/sbx-demo-smo
  git init -q -b main
  git config user.name "Demo User"
  git config user.email "demo@example.com"
  git add -A
  git commit -q -m "Initial commit"
'

echo "==> installing start-demo"
# One-time presenter setup, run from the terminal as `start-demo`. sbx login
# is interactive and the account belongs to whoever is presenting, so it can't
# be baked into the lab.
install -m 0755 /opt/lab/files/start-demo /usr/local/bin/start-demo

echo "==> provisioning complete"
