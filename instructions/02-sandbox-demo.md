# Build a Docker Sandbox

**Talking point:** this is the same terminal you use every day. Normally you'd point Claude
Code at a repo and go. It uses that repo, but it can reach your whole computer. A sandbox
gives the agent a microVM that only gets this one folder.

Confirm `sbx` is installed and look at the project you're about to mount:

```bash
cd ~/sbx-demo-smo
sbx version
ls
cat README.md
```

Create a sandbox for this repo with Claude as the agent, then list it:

```bash
sbx create --name demo claude .
sbx ls
```

Run it:

```bash
sbx run --name demo
```

Inside the sandbox, ask the agent:

- "What is the current working directory?" shows the sandbox's workspace.
- "List the files in my home directory." shows only what the sandbox can see, not the host.

Exit the sandbox when done.

## Reference slides

![Agents went from autocomplete to autonomous execution](../assets/image1.jpg)

![Your laptop is the new prod](../assets/image2.jpg)

![Every useful agent is built on the lethal trifecta](../assets/image3.jpg)

![Docker AI Governance: three parts, one policy and control layer](../assets/image4.jpg)

![Each session gets its own microVM, its own Docker daemon, and no path back to the host](../assets/image5.jpg)
