// Tasks for the Start Here chapter. Each condition is checked when the
// learner clicks "Check" on the task in the instructions. Check scripts run
// in the lab container (as root, by default), so they read the demo user's
// shell history and a marker file written by start-demo.

resource "task" "look_around" {
  description     = "Look around the workspace"
  success_message = "🕵️ Detective work complete. You know exactly where you are!"

  config {
    target = resource.container.workstation
  }

  condition "ran_pwd" {
    description = "Run `pwd` to see which folder you're standing in"

    check {
      script          = "scripts/task/look_around/ran_pwd.sh"
      failure_message = "🤔 I haven't seen a `pwd` yet. Type it in the Shell tab and press Enter!"
    }
  }

  condition "ran_ls" {
    description = "Run `ls` to see what's inside (spot the `kit/` folder)"

    check {
      script          = "scripts/task/look_around/ran_ls.sh"
      failure_message = "🔍 No `ls` yet. Type it in the Shell tab and press Enter!"
    }
  }
}

resource "task" "run_setup" {
  description     = "Run the one-time setup"
  success_message = "🎉 You're signed in and ready to build a sandbox!"

  config {
    target = resource.container.workstation
  }

  condition "ran_start_demo" {
    description = "Run `start-demo` in the Shell tab"

    check {
      script          = "scripts/task/run_setup/ran_start_demo.sh"
      failure_message = "🚀 Launch not detected. Type `start-demo` in the Shell tab and press Enter!"
    }
  }

  condition "signed_in" {
    description = "Open the sign-in link, click the blue Confirm button, and come back"

    check {
      script          = "scripts/task/run_setup/signed_in.sh"
      failure_message = "⏳ Not signed in yet. Click the link `start-demo` printed, hit the blue Confirm button, then press Check again."
    }
  }
}
