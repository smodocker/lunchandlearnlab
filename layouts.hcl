resource "layout" "demo" {
  column {
    tab "terminal" {
      title  = "Shell"
      target = resource.terminal.shell
    }
  }

  column {
    width = 33
    instructions {
      closeable = true
    }
  }
}
