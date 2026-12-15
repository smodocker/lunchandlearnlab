resource "layout" "demo" {
  column {
    tab "terminal" {
      title  = "Shell"
      target = resource.terminal.shell
    }

    tab "answers" {
      title  = "📝 Answers"
      target = resource.external_website.answers
    }
  }

  column {
    width = 33
    instructions {
      closeable = true
    }
  }
}
