# Network and Files

**Talking point:** teams want agents to run with real autonomy, but with confidence they
won't take unplanned, destructive actions. Network and filesystem policies give admins
guardrails, and sandboxes enforce them.

In **AI Gov** (app.docker.com, on your own machine), show the network policies and the
filesystem policy that apply to your team.

Back in the **Shell** tab, show the TUI and the secret you already stored in the setup:

```bash
sbx tui
sbx secret ls
```

Try to mount your home directory. If your org's filesystem policy blocks `$HOME`, this is
denied:

```bash
sbx create claude ~
```

Create a sandbox in a safe folder instead, and start it:

```bash
mkdir -p ~/will-work
sbx create --name will-work claude ~/will-work
sbx ls
sbx run --name will-work
```

Inside the sandbox, ask the agent (results depend on your team's network policy):

- "Can you reach google.com?"
- "Can you reach docker.com?"
- "What is the current working directory?"
- "Can you create an empty file named `this-works` in the current directory?" works.
- "Can you create another file `will-not-work` at `~/`?" looks like it works, but the file
  only exists inside the sandbox, not on the host.
- `! cd ..` drops to a shell, and the directory snaps back because the sandbox is pinned to
  its workspace.

Exit the sandbox, then confirm on the host:

```bash
ls ~/will-work       # this-works is here: the workspace is shared with the host
ls ~/will-not-work   # doesn't exist: that file never left the sandbox
```
