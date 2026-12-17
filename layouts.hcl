resource "layout" "demo" {
  column {
    tab "terminal" {
      title  = "Shell"
      target = resource.terminal.shell
    }

    tab "api_docs" {
      title  = "REST API"
      target = resource.service.api_docs
    }
  }

  column {
    width = 33
    instructions {
      closeable = true
    }
  }
}
