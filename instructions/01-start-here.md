# Start Here

Run the one-time setup in the **Shell** tab. It signs in to `sbx`, stores your GitHub token, and registers the Notion MCP server:

```bash
start-demo
```

Then create and run a sandbox with the Helm/kubectl kit:

```bash
sbx create --name kit claude . --kit ./kit/
sbx run --name kit
```
