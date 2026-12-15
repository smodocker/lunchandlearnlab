// One "just for fun" quiz per chapter, shown on that chapter's Quick Questions
// page. Instruqt quizzes are graded, and a multiple-choice question is only
// passed when every correct answer is selected. To keep these a joke rather
// than a test, every option is a correct answer: learners tick them all.

resource "multiple_choice_question" "fun_start" {
  question = "Your container works on your laptop but not in prod. What do you do? (Trick question: every answer is correct, so select them all to continue 😄)"

  answer = [
    "Ship the laptop",
    "Ship the container",
    "Blame DNS",
    "Restart and pray",
  ]
}

resource "quiz" "fun_start" {
  questions = [resource.multiple_choice_question.fun_start]
}

resource "multiple_choice_question" "fun_sandbox" {
  question = "If your AI agent were a pet, it would be... (Trick question: they're all correct, so select them all to continue 🐾)"

  answer = [
    "A golden retriever (eager, chews the furniture)",
    "A cat (ignores instructions)",
    "A raccoon (into everything)",
    "A goldfish (forgets everything)",
  ]
}

resource "quiz" "fun_sandbox" {
  questions = [resource.multiple_choice_question.fun_sandbox]
}

resource "multiple_choice_question" "fun_kits" {
  question = "What belongs in every sandbox kit? (Trick question: all of it, so select them all to continue 🧰)"

  answer = [
    "jq",
    "vim (so nobody can ever exit)",
    "sl, the steam locomotive",
    "An emotional support rubber duck",
  ]
}

resource "quiz" "fun_kits" {
  questions = [resource.multiple_choice_question.fun_kits]
}

resource "multiple_choice_question" "fun_network" {
  question = "Your agent asks for \"quick, read-only access\" to your whole home directory. You say... (Trick question: every answer is correct, so select them all to continue 🛡️)"

  answer = [
    "Absolutely not",
    "Only if it says please",
    "Sure, what could go wrong",
    "Let me check with legal",
  ]
}

resource "quiz" "fun_network" {
  questions = [resource.multiple_choice_question.fun_network]
}

resource "multiple_choice_question" "fun_mcp" {
  question = "MCP stands for Model Context Protocol. A better name might be... (Trick question: they're all correct, so select them all to continue 🔌)"

  answer = [
    "Mostly Concerning Permissions",
    "Many Cool Plugins",
    "Magic Connector for Pizza",
    "Please, Don't",
  ]
}

resource "quiz" "fun_mcp" {
  questions = [resource.multiple_choice_question.fun_mcp]
}

resource "multiple_choice_question" "fun_audit" {
  question = "The audit log of your agent's day would be titled... (Trick question: they're all correct, so select them all to continue 📜)"

  answer = [
    "Things I Did While You Were at Lunch",
    "Confessions of a Helpful Intern",
    "Git Blame: Robot Edition",
    "Nothing to See Here",
  ]
}

resource "quiz" "fun_audit" {
  questions = [resource.multiple_choice_question.fun_audit]
}
