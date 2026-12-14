resource "page" "start_here" {
  title = "Start Here"
  file  = "instructions/01-start-here.md"

  activities = {
    "look_around" = resource.task.look_around
    "run_setup"   = resource.task.run_setup
  }
}

resource "page" "build_sandbox" {
  title = "Build a Docker Sandbox"
  file  = "instructions/02-sandbox-demo.md"
}

resource "page" "sandbox_kits" {
  title = "Sandbox Kits"
  file  = "instructions/03-sandbox-kits.md"
}

resource "page" "network_and_files" {
  title = "Network and Files"
  file  = "instructions/04-network-and-files.md"
}

resource "page" "mcp_server" {
  title = "MCP Server"
  file  = "instructions/05-mcp-server.md"
}

resource "page" "audit_log" {
  title = "Audit Log"
  file  = "instructions/06-audit-log.md"
}
