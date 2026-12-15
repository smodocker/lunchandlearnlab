resource "page" "start_here" {
  title = "Start Here"
  file  = "instructions/01-start-here.md"

  activities = {
    "look_around" = resource.task.look_around
    "run_setup"   = resource.task.run_setup
  }
}

resource "page" "questions_start_here" {
  title = "Quick Questions: Start Here"
  file  = "instructions/q1-start-here.md"

  activities = {
    "fun"  = resource.quiz.fun_start
    "open" = resource.quiz.open_start
  }
}

resource "page" "build_sandbox" {
  title = "Build a Docker Sandbox"
  file  = "instructions/02-sandbox-demo.md"
}

resource "page" "questions_build_sandbox" {
  title = "Quick Questions: Build a Docker Sandbox"
  file  = "instructions/q2-build-sandbox.md"

  activities = {
    "fun" = resource.quiz.fun_sandbox
  }
}

resource "page" "sandbox_kits" {
  title = "Sandbox Kits"
  file  = "instructions/03-sandbox-kits.md"
}

resource "page" "questions_sandbox_kits" {
  title = "Quick Questions: Sandbox Kits"
  file  = "instructions/q3-sandbox-kits.md"

  activities = {
    "fun" = resource.quiz.fun_kits
  }
}

resource "page" "network_and_files" {
  title = "Network and Files"
  file  = "instructions/04-network-and-files.md"
}

resource "page" "questions_network_and_files" {
  title = "Quick Questions: Network and Files"
  file  = "instructions/q4-network-and-files.md"

  activities = {
    "fun" = resource.quiz.fun_network
  }
}

resource "page" "mcp_server" {
  title = "MCP Server"
  file  = "instructions/05-mcp-server.md"
}

resource "page" "questions_mcp_server" {
  title = "Quick Questions: MCP Server"
  file  = "instructions/q5-mcp-server.md"

  activities = {
    "fun"  = resource.quiz.fun_mcp
    "open" = resource.quiz.open_mcp
  }
}

resource "page" "audit_log" {
  title = "Audit Log"
  file  = "instructions/06-audit-log.md"
}

resource "page" "questions_audit_log" {
  title = "Quick Questions: Audit Log"
  file  = "instructions/q6-audit-log.md"

  activities = {
    "fun"  = resource.quiz.fun_audit
    "open" = resource.quiz.open_audit
  }
}
