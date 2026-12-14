# Audit Log

**Talking point:** "who did what, when, and what happened" is a standard requirement for
agentic workflows. AI Gov centralizes this logging.

In **AI Gov** (app.docker.com), open **Audit Logging**, filter **Principal** to your Docker
username, and **Action** to **Deny**. You should see the denials from this session: the
filesystem denial from the home-directory mount, and any MCP registration or tool denials.

Then show **Export and Connectors** for the available export destinations, such as streaming
decisions to a SIEM.
