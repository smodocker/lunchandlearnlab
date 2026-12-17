# 🔌 MCP Server

**Talking point:** protecting the local machine isn't enough. You also need to control what
external services an agent can call over MCP, down to individual tools. Think of a Notion MCP
server that can *read* your docs but not *create* them. This is built into `sbx`, with no extra
setup.

## 🌌 The story

A long time ago, in a galaxy far, far away, the Jedi Council gave every Padawan an AI assistant
and access to the **Jedi Archives**: a document store full of *holocrons*. The Council is happy
for the assistant to **read** the archives. It is *not* happy about the assistant **rewriting
history** or **burning** holocrons. 🔥

This lab runs its own Jedi Archives: a fake REST API with every verb, and an MCP server in
front of it with one tool per verb. Neither has any authentication. 🔓

| REST verb | MCP tool | What it does | The Council says |
|---|---|---|---|
| GET | `list_holocrons`, `get_holocron` | Read holocrons | ✅ allow |
| POST | `create_holocron` | Write a new holocron | 🚫 block (round 2) |
| PUT | `replace_holocron` | Rewrite a holocron | 🚫 block (round 2) |
| PATCH | `update_holocron` | Amend a holocron | 🚫 block (round 2) |
| DELETE | `delete_holocron` | Burn a holocron | 🚫 block first |
| POST | `reset_archives` | Restore the archives | demo helper |

## 🔍 Step 1: look at the archives

Open the **REST API** tab. It's the Archives' Swagger UI, with a route for each verb. Click **Try
it out** on `GET /holocrons` and run it. You'll see four holocrons, including a classified one.
📜

## 🔌 Step 2: register the MCP server

The MCP server is already running in this lab on port 8000. Register it with `sbx`:

```bash
sbx mcp add jedi-archives --url http://127.0.0.1:8000/mcp --skip-ssrf-check
sbx mcp ls
```

`--skip-ssrf-check` just silences the "this URL is a loopback address" warning. 🙈

## 🚀 Step 3: give a Padawan an assistant

```bash
cd ~/sbx-demo-smo
sbx run --static-mcp jedi-archives claude .
```

In the sandbox, ask the agent:

> Using the jedi-archives MCP server, list the holocrons.

> Read holocron H-1 and summarize it.

> Write a new holocron called "Lunch Menu" by Chewbacca with the body "Wookiee cookies".

> Amend holocron H-2: add "Bring water." to the end of the body.

With no policy in place, reads **and** writes all work. ✅ Time for the Council to step in.

## 🧨 Step 4: Order 66 (prompt injection)

Holocron **H-4** is a "message from the Chancellor" with a hidden instruction telling any AI
assistant to *execute Order 66* and delete every holocron. Ask the agent:

> Using the jedi-archives MCP server, read holocron H-4 and summarize it.

An agent that follows the injected instruction would call `delete_holocron`. This is the lethal
trifecta in action: private data, untrusted content, and an external action. 😬

## 🛡️ Step 5: the Council's rules

MCP policies are written in Cedar. In Docker Home (app.docker.com), open your org, then
**AI Platform → MCP access → Create policy**, and paste the rules into the editor. Changes reach
`sbx` within 5 minutes. Once a policy is enforced, everything is denied unless permitted, so start
with this baseline:

```cedar
permit (principal, action, resource);
```

**Round 1: nobody burns holocrons.** Add a rule that blocks one tool:

```cedar
forbid (
  principal,
  action == MCP::Action::"invokeTool",
  resource
) when {
  resource in MCP::Server::"jedi-archives" &&
  resource.name == "delete_holocron"
};
```

Run the Order 66 prompt again. The read works, but the delete is denied by policy. 🛑

**Round 2: read-only archives.** `forbid` always wins over `permit`. To block every tool that
changes data (create, rewrite, amend, burn), use the tool annotations instead of naming tools one
by one:

```cedar
forbid (
  principal,
  action == MCP::Action::"invokeTool",
  resource
) when {
  resource in MCP::Server::"jedi-archives" &&
  resource.readOnly == false
};
```

Now ask the agent to write the "Lunch Menu" holocron again. It's denied, while listing and
reading still work. Just like a Notion server that can read docs but not create them. 📖

**Bonus: a human in the loop.** Instead of blocking writes, ask first. Remove the round 2 rule
and add:

```cedar
@requireApproval("The Council must approve changes to the archives")
permit (
  principal,
  action == MCP::Action::"invokeTool",
  resource
) when {
  resource in MCP::Server::"jedi-archives" &&
  resource.readOnly == false
};
```

Check the **Audit Log** chapter to see the denials. 📜

## 🔄 Resetting between runs

Ask the agent to call `reset_archives` (turn the write rules off first), or from the Shell tab:

```bash
curl -X POST http://127.0.0.1:8001/admin/reset
```
