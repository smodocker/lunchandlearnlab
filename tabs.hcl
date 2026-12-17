resource "terminal" "shell" {
  target = resource.container.workstation

  // Don't attach until provisioning has finished, so the first prompt is a
  // ready environment (user, Docker, sbx and the demo project all exist).
  depends_on = [resource.exec.provision]

  shell = "/bin/bash"
  user  = "demo"

  // Deliberately no `group` argument - see aig-demo-se/tabs.hcl. The session
  // doesn't pick up supplementary groups reliably, so provision.sh opens
  // /dev/kvm and the Docker socket directly instead.
  //
  // This replaces the track's `cmd: tmux new-session -A -D -s agent "su - demo"`.
  // A Labs 2.0 terminal tab is one persistent session for the whole lab, so
  // the tmux wrapper that kept the shell alive across challenges isn't needed.
  working_directory = "/home/demo/sbx-demo-smo"
}

// The demo REST API's Swagger UI (port 8001 in the lab container), so the
// presenter can show every REST verb before wrapping the API in an MCP server.
// It's open: no authentication.
resource "service" "api_docs" {
  target = resource.container.workstation
  port   = 8001
}
