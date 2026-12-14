resource "lab" "sbx_demo_smo" {
  title       = "Docker Sandboxes (sbx) and AI Gov"
  description = "AI Gov demo for Docker Sandboxes: a terminal with sbx installed and a Helm/kubectl kit, walking through building a sandbox, kits, network and file policy, MCP servers and the audit log, plus the talk-track slides."

  settings {
    // The track this lab came from allowed 8 hours (timelimit: 28800).
    timelimit {
      duration = "8h"
    }

    idle {
      enabled = true
      timeout = "1h30m"
    }
  }

  layout = resource.layout.demo

  content {
    chapter "sbx_demo_smo" {
      title = "AI Gov Demo"

      page "start_here" {
        title     = "1. Start Here"
        reference = resource.page.start_here
      }

      page "build_sandbox" {
        title     = "2. Build a Docker Sandbox"
        reference = resource.page.build_sandbox
      }

      page "sandbox_kits" {
        title     = "3. Sandbox Kits"
        reference = resource.page.sandbox_kits
      }

      page "network_and_files" {
        title     = "4. Network and Files"
        reference = resource.page.network_and_files
      }

      page "mcp_server" {
        title     = "5. MCP Server"
        reference = resource.page.mcp_server
      }

      page "audit_log" {
        title     = "6. Audit Log"
        reference = resource.page.audit_log
      }
    }
  }
}
