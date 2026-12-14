# 👋 Start Here

## 📍 Where you are

You're in a terminal on the lab's machine, sitting inside a project folder called
`sbx-demo-smo`. Think of it as your laptop's terminal, minus the 47 browser tabs. 🙃

Take a look around:

```bash
pwd
ls
```

You'll see two things:

- 📄 `README.md`, a note about the demo workspace.
- 🧰 `kit/`, a tiny kit that adds `helm` and `kubectl` to a sandbox. It's the star of
  chapter 3, so no peeking yet.

This folder is a Git repo with one commit. It's the **workspace**: the one folder the agent
gets to work in when we build a sandbox in the next chapter.

<instruqt-task id="look_around">

**🕵️ Task 1: play detective.** Type `pwd` and then `ls` in the **Shell** tab, then click
**Check**.

</instruqt-task>

## 🚀 Step 1: One-time setup

Before you build anything, run the setup script once:

```bash
start-demo
```

It does two things. Here's what each one does and why we bother.

**1. 🔑 `sbx login`**

Signs the `sbx` CLI in to your Docker account. Sandbox policies belong to your account and
team, so `sbx` has to know who you are before it does anything.

You'll see a line that looks like this:

```
  Open this URL to sign in: https://login.docker.com/activate?user_code=MSBX-TXMX
```

Click that link and it opens a new tab. Click the blue **Confirm** button, then come back to
this screen. (Your code will be different from the one above. That's normal.)

**2. 📋 `sbx ls`**

Lists your sandboxes. Right now that's an empty list, and that's fine. The real job here is to
wake up the `sbx` background service now that you're signed in, so it's ready when you need it.

<instruqt-task id="run_setup">

**🚀 Task 2: launch the setup.** Run `start-demo` in the **Shell** tab, click the sign-in link,
press the blue **Confirm** button, come back here, and click **Check**.

</instruqt-task>

## ✅ All set

That's the whole setup. In the next chapter we build a sandbox, with no sand required. 🏖️
