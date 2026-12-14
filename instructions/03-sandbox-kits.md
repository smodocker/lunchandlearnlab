# Sandbox Kits

**Talking point:** sandboxes ship with common tools by default, but kits let you declare
extra tooling, or build fully custom sandboxes, with a small descriptor.

Open the kit that came with this project:

```bash
cd ~/sbx-demo-smo
cat kit/spec.yaml
cat kit/spec.dockerfile
```

The descriptor declares a v3 mixin that provides `helm` and `kubectl`, and the Dockerfile
installs them. The build file is named after the descriptor (`spec.yaml` pairs with
`spec.dockerfile`).

If you didn't already create it on the first page, create a sandbox with the kit and run it:

```bash
sbx create --name kit claude . --kit ./kit/
sbx run --name kit
```

Inside the sandbox, check that the tools from the kit are there:

```
! helm version
! kubectl version --client
```

Exit the sandbox when done.
