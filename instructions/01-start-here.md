# Start Here

## Where you are

You're in a terminal on the lab's machine, sitting inside a project folder called
`sbx-demo-smo`. Think of it as your laptop's terminal, minus the 47 browser tabs.

Take a look around:

```bash
pwd
ls
```

You'll see two things:

- `README.md`, a note about the demo workspace.
- `kit/`, a tiny kit that adds `helm` and `kubectl` to a sandbox. It's the star of
  chapter 3, so no peeking yet.

This folder is a Git repo with one commit. It's the **workspace**: the one folder the agent
gets to work in when we build a sandbox in a minute.

## Step 1: One-time setup

Before you build anything, run the setup script once:

```bash
start-demo
```

It walks through four things. Here's what each one does and why we bother.

**1. `sbx login`**

Signs the `sbx` CLI in to your Docker account. It prints a link, so open it in your own
browser and approve it. Sandbox policies belong to your account and team, so `sbx` has to
know who you are before it does anything.

**2. `sbx ls`**

Lists your sandboxes. Right now that's an empty list, and that's fine. The real job here is to
wake up the `sbx` background service now that you're signed in, so it's ready when you need it.

**3. GitHub token (`sbx secret set github`)**

Paste a GitHub personal access token when asked. The characters won't show up as you type,
which is normal, nothing's broken. `sbx` stores it as a secret and swaps it into requests
when the sandbox talks to GitHub, so the agent can use GitHub without ever holding your real
token. You'll peek at it again in chapter 4.

**4. Notion MCP server (`sbx mcp add notion`)**

Registers Notion as a tool the agent can call, then checks whether you've authorized it yet.
If not, `sbx` prints a sign-in link. Open it in your browser and sign in to Notion. Your
browser will then try to jump to an address starting with `http://127.0.0.1:...` and fail.
That's expected: that address points at this lab machine, not your laptop. Copy the whole
failed URL from your address bar and paste it back into the terminal. The script replays it
for you. It ends by running `sbx mcp ls` so you can see Notion on the list. It gets its own
chapter later.

## Step 2: Build a sandbox (no sand required)

Now for the main event. One command creates the sandbox, and one command runs it.

Create a sandbox named `new-sandy`, with Claude as the agent, and this folder as its workspace:

```bash
sbx create --name new-sandy claude .
```

- `sbx create` makes a new sandbox.
- `--name new-sandy` is just a label so you can find it later.
- `claude` is the agent that lives inside.
- `.` means "this folder", so only `sbx-demo-smo` gets mounted. The rest of the machine stays
  out of reach.

Check that it exists:

```bash
sbx ls
```

Then step inside:

```bash
sbx run --name new-sandy
```

You're now talking to Claude inside its own microVM. Sign in with `/login` if it asks, then
try this:

> What files can you see?

Spoiler: just the ones in this folder. No beach, no problem.

Type `/exit` to leave when you're done.

## What's next

The sandbox you just built is a plain one. In chapter 3 we build another with the kit and
add some tools to it.
