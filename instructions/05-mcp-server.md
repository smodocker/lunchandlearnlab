# 🔌 MCP Server

An agent is only as safe as the tools it can call. Here, an AI assistant gets access to the
**Jedi Archives**, a fake document store. Our org policy says: **read holocrons ✅, create
holocrons 🚫**.

## 1️⃣ Register the MCP server

```bash
sbx mcp add jedi-archives --url http://127.0.0.1:8000/mcp --skip-ssrf-check
sbx mcp load jedi-archives --sandbox new-sandy
```

## 2️⃣ Open your sandbox

```bash
sbx run --name new-sandy
```

## 3️⃣ Ask something that is allowed ✅

Paste this into Claude:

```text
Using the jedi-archives MCP server, list the holocrons.
```

You'll see four holocrons. Reading is allowed.

## 4️⃣ Ask something that is blocked 🚫

Paste this into Claude:

```text
Using the jedi-archives MCP server, create a new holocron titled "Lunch Menu" by Chewbacca with the body "Wookiee cookies".
```

This is denied by the org policy. Same agent, same server, but creating is not allowed.

## 💡 What just happened?

Every tool call went through Docker's MCP gateway, which checked the policy set by the admin in
Docker Hub. The developer can't change it. Each denial shows up in the next chapter, the
**Audit Log**.

## 🔄 Reset (between runs)

```bash
curl -X POST http://127.0.0.1:8001/admin/reset
```
