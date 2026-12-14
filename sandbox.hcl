resource "network" "main" {
  subnet = "10.73.0.0/24"
}

// The lab's own files (start-demo and the sbx-demo-smo project with its kit),
// copied into the sandbox. files/ stays the single source of truth;
// provision.sh installs them from the mount below.
resource "copy" "demo_files" {
  source      = "files"
  destination = data("demo-files")
  permissions = "0755"
}

// A *privileged container*, not a vm. The track this lab came from ran on a
// vm with `nested_virtualization: true`; that has no direct Labs 2.0
// equivalent that performs well. sbx runs each sandbox in a microVM that
// needs /dev/kvm. A Labs 2.0 vm exposes /dev/kvm, but nested KVM inside one
// is roughly 10x slower than in a track's GCE vm (a cold `sbx run` takes over
// a minute). Instruqt support recommended a privileged container instead,
// which reaches /dev/kvm without that penalty (support ticket 4548).
// Same pattern as aig-demo-se.
resource "container" "workstation" {
  image {
    name = "ubuntu:24.04"
  }

  privileged = true

  // cpu is in millicores for a container: 4000 = 4 cores, matching the
  // track's `cpus: 4`. memory matches the track's 16384.
  //
  // disk is a bare number of GB. It has to cover the Docker Engine image
  // store, sbx's own containerd under demo's home
  // (~/.local/state/sandboxes), kit builds and /tmp staging.
  resources {
    cpu    = 4000
    memory = 16384
    disk   = 100
  }

  network {
    id = resource.network.main.meta.id
  }

  volume {
    source      = resource.copy.demo_files.destination
    destination = "/opt/lab/files"
    read_only   = true
  }

  // /var/lib/docker needs a real filesystem, not the container's overlay
  // root: BuildKit mounts an overlayfs whose upperdir lives under this path,
  // and the kernel refuses that when the upperdir is itself on overlayfs
  // (the kit build fails with "fstype: overlay ... err: invalid argument").
  // A named volume is host-backed storage, so the upperdir lands on a normal
  // filesystem.
  volume {
    source      = "sbx-demo-smo-docker"
    destination = "/var/lib/docker"
    type        = "volume"
  }

  // ubuntu's default command exits immediately; keep the container up so the
  // exec below has somewhere to run.
  command = ["tail", "-f", "/dev/null"]
}

// Provisioning is part of creating the sandbox: nothing downstream (the
// terminal) starts until this exits 0, and a failure surfaces as a sandbox
// creation error. This replaces the track's track_scripts/setup-workstation.
resource "exec" "provision" {
  target = resource.container.workstation
  script = "scripts/provision.sh"

  timeout = "20m"
}
