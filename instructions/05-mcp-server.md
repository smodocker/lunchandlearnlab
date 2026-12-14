# 🔌 MCP Server

**Talking point:** protecting the local machine isn't enough. You also need to control what
external services an agent can call over MCP, down to individual tools. This is built into
`sbx`, with no extra setup.

In **AI Gov**, show the MCP policies for your team: which servers are allowed or blocked,
and which individual tools are restricted. 🔒

If your team blocks a server, trying to register it is denied by policy. For example: 🚫

```bash
sbx mcp add opine --url https://app.tryopine.com/mcp
```

## 🚧 Coming soon

We're building our own dummy Docker MCP server that anyone can use, with a few simple tools.
This chapter will walk through registering it and calling it from a sandbox.
