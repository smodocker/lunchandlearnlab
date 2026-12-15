// One "just for fun" quiz per chapter, shown on that chapter's Quick Questions
// page. Each is a single-choice question with one punchline answer and a few
// plausible-but-wrong distractors, and hints so nobody gets stuck.

resource "single_choice_question" "fun_start" {
  question = "A developer says \"it works on my machine.\" What's the classic Docker answer? 🐳"
  answer   = "Then we'll ship your machine"

  distractors = [
    "Have you tried turning it off and on again?",
    "Blame DNS",
    "Rewrite it in Rust",
  ]

  hints = [
    "This is the joke Docker was famously built around",
    "The answer involves shipping something very large",
  ]
}

resource "quiz" "fun_start" {
  questions  = [resource.single_choice_question.fun_start]
  show_hints = true
}

resource "single_choice_question" "fun_sandbox" {
  question = "Which pet best describes an AI agent with full access to your laptop? 🐾"
  answer   = "A raccoon (into everything)"

  distractors = [
    "A golden retriever (eager, chews the furniture)",
    "A cat (ignores instructions)",
    "A goldfish (forgets everything)",
  ]

  hints = [
    "Think about who raids the trash at night",
    "It gets into everything it can reach",
  ]
}

resource "quiz" "fun_sandbox" {
  questions  = [resource.single_choice_question.fun_sandbox]
  show_hints = true
}

resource "single_choice_question" "fun_kits" {
  question = "What is the one thing every sandbox kit absolutely needs? 🧰"
  answer   = "An emotional support rubber duck"

  distractors = [
    "vim (so nobody can ever exit)",
    "sl, the steam locomotive",
    "A fire extinguisher",
  ]

  hints = [
    "Every developer talks to one when debugging",
    "It's yellow and floats",
  ]
}

resource "quiz" "fun_kits" {
  questions  = [resource.single_choice_question.fun_kits]
  show_hints = true
}

resource "single_choice_question" "fun_network" {
  question = "Your agent asks for \"quick, read-only access\" to your whole home directory. You say... 🛡️"
  answer   = "Absolutely not"

  distractors = [
    "Only if it says please",
    "Sure, what could go wrong",
    "Let me check with legal",
  ]

  hints = [
    "Remember what a sandbox is for",
    "Your SSH keys live in your home directory",
  ]
}

resource "quiz" "fun_network" {
  questions  = [resource.single_choice_question.fun_network]
  show_hints = true
}

resource "single_choice_question" "fun_mcp" {
  question = "What does MCP actually stand for? 🔌"
  answer   = "Model Context Protocol"

  distractors = [
    "Mostly Concerning Permissions",
    "Magic Connector for Pizza",
    "Many Cool Plugins",
  ]

  hints = [
    "It's about giving a model context",
    "Only one of these is not a joke",
  ]
}

resource "quiz" "fun_mcp" {
  questions  = [resource.single_choice_question.fun_mcp]
  show_hints = true
}

resource "single_choice_question" "fun_audit" {
  question = "Which question does an audit log answer? 📜"
  answer   = "Who did what, and when?"

  distractors = [
    "Is it lunch yet?",
    "Why is the build red?",
    "What's the Wi-Fi password?",
  ]

  hints = [
    "Think accountability",
    "It records actions, actors and timestamps",
  ]
}

resource "quiz" "fun_audit" {
  questions  = [resource.single_choice_question.fun_audit]
  show_hints = true
}
