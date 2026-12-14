# 🏗️ Build a Docker Sandbox

**Talking point:** this is the same terminal you use every day. Normally you'd point Claude
Code at a repo and go. It uses that repo, but it can reach your whole computer. A sandbox
gives the agent a microVM that only gets this one folder.

## 🏖️ How to build a sandbox (no sand required)

One command creates the sandbox, and one command runs it.

Make sure you're in the project folder:

```bash
cd ~/sbx-demo-smo
```

Create a sandbox named `new-sandy`, with Claude as the agent, and this folder as its workspace:

```bash
sbx create --name new-sandy claude .
```

- 🛠️ `sbx create` makes a new sandbox.
- 🏷️ `--name new-sandy` is just a label so you can find it later.
- 🤖 `claude` is the agent that lives inside.
- 📁 `.` means "this folder", so only `sbx-demo-smo` gets mounted. The rest of the machine stays
  out of reach.

Check that it exists:

```bash
sbx ls
```

Then step inside:

```bash
sbx run --name new-sandy
```

You're now talking to Claude inside its own microVM. 🎉 Sign in with `/login` if it asks, then
try this:

> What files can you see?

Spoiler: just the ones in this folder. No beach, no problem. 🌴

Type `/exit` to leave when you're done.

## 🖼️ Reference slides

![Agents went from autocomplete to autonomous execution](../assets/image1.jpg)

![Your laptop is the new prod](../assets/image2.jpg)

![Every useful agent is built on the lethal trifecta](../assets/image3.jpg)

![Docker AI Governance: three parts, one policy and control layer](../assets/image4.jpg)

![Each session gets its own microVM, its own Docker daemon, and no path back to the host](../assets/image5.jpg)
