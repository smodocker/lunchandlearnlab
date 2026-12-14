resource "lab" "sbx_demo_smo" {
  title       = "Docker Sandboxes (sbx) and AI Gov"
  description = "AI Gov demo for Docker Sandboxes: a terminal with sbx installed, a Helm/kubectl kit, a GitHub secret and the Notion MCP server, plus the talk-track slides."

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

      page "sandbox_demo" {
        title     = "2. Sandbox Demo"
        reference = resource.page.sandbox_demo
      }
    }
  }
}
