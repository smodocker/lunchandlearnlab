# MCP Server

**Talking point:** protecting the local machine isn't enough. You also need to control what
external services an agent can call over MCP, down to individual tools. This is built into
`sbx`, with no extra setup.

In **AI Gov**, show the MCP policies for your team: which servers are allowed or blocked,
and which individual tools (like creating a page) are restricted.

If your team blocks a server, trying to register it is denied by policy. For example:

```bash
sbx mcp add opine --url https://app.tryopine.com/mcp
```

The Notion MCP server was already registered and authorized by `start-demo` on the first
page. Confirm it's ready:

```bash
sbx mcp auth status notion
sbx mcp ls
```

Start a sandbox with Notion statically loaded:

```bash
cd ~/sbx-demo-smo
sbx run --static-mcp notion claude .
```

In the sandbox, run `/mcp` and disable the built-in Claude Notion connector so requests are
unambiguous, then ask:

> Can you use the Notion mcp server from the mcp-gateway to read my personal notion page.

Then try to create a page. If your team restricts that tool, this fails with a policy
denial:

> Can you use the Notion mcp server from the mcp-gateway to create a new test page.

> What was the error you got?

Exit the sandbox when done.
