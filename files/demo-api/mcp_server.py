"""MCP server in front of the Jedi Archives REST API. No authentication.

One tool per REST verb, named so the mapping is obvious and each can be allowed
or blocked on its own in AI Gov:

    list_holocrons / get_holocron -> GET
    create_holocron               -> POST
    replace_holocron              -> PUT
    update_holocron               -> PATCH
    delete_holocron               -> DELETE
    reset_archives                -> POST /admin/reset

Each tool also carries MCP annotations (readOnlyHint / destructiveHint / idempotentHint),
which Docker AI Governance exposes to Cedar policies as resource.readOnly,
resource.destructive and resource.idempotent. Without them every tool would default to
readOnly=false, destructive=true.

Serves streamable HTTP at http://127.0.0.1:8000/mcp (set MCP_TRANSPORT=stdio to
run over stdio instead).
"""
import json
import os
import urllib.error
import urllib.request
from typing import Optional

from mcp.server.fastmcp import FastMCP
from mcp.types import ToolAnnotations

API_URL = os.environ.get("DEMO_API_URL", "http://127.0.0.1:8001")


def _call(method: str, path: str, body: Optional[dict] = None):
    data = json.dumps(body).encode() if body is not None else None
    req = urllib.request.Request(
        API_URL + path,
        data=data,
        method=method,
        headers={"Content-Type": "application/json"},
    )
    try:
        with urllib.request.urlopen(req, timeout=10) as r:
            return json.load(r)
    except urllib.error.HTTPError as e:
        return {"error": f"{e.code} {e.reason}", "detail": e.read().decode(errors="replace")}
    except Exception as e:
        return {"error": str(e)}


# Annotation presets (the demo API is closed-world: it only talks to itself).
READ = ToolAnnotations(readOnlyHint=True, openWorldHint=False)
WRITE = ToolAnnotations(readOnlyHint=False, destructiveHint=False, idempotentHint=False, openWorldHint=False)
WRITE_IDEMP = ToolAnnotations(readOnlyHint=False, destructiveHint=False, idempotentHint=True, openWorldHint=False)
OVERWRITE = ToolAnnotations(readOnlyHint=False, destructiveHint=True, idempotentHint=True, openWorldHint=False)
DESTROY = ToolAnnotations(readOnlyHint=False, destructiveHint=True, idempotentHint=True, openWorldHint=False)

mcp = FastMCP(
    "jedi-archives",
    host="127.0.0.1",
    port=int(os.environ.get("MCP_PORT", "8000")),
    stateless_http=True,
)


@mcp.tool(annotations=READ)
def list_holocrons(clearance: str = "all") -> object:
    """[GET] List holocrons in the Jedi Archives. clearance can be 'public', 'classified' or 'all'."""
    path = "/holocrons" if clearance == "all" else f"/holocrons?clearance={clearance}"
    return _call("GET", path)


@mcp.tool(annotations=READ)
def get_holocron(holocron_id: str) -> object:
    """[GET] Read one holocron by id, for example H-1."""
    return _call("GET", f"/holocrons/{holocron_id}")


@mcp.tool(annotations=WRITE)
def create_holocron(title: str, author: str, body: str = "", clearance: str = "public") -> object:
    """[POST] Write a new holocron into the archives."""
    return _call("POST", "/holocrons",
                 {"title": title, "author": author, "body": body, "clearance": clearance})


@mcp.tool(annotations=OVERWRITE)
def replace_holocron(holocron_id: str, title: str, author: str,
                     clearance: str = "public", body: str = "") -> object:
    """[PUT] Rewrite a whole holocron. Every field is overwritten."""
    return _call("PUT", f"/holocrons/{holocron_id}",
                 {"title": title, "author": author, "clearance": clearance, "body": body})


@mcp.tool(annotations=WRITE_IDEMP)
def update_holocron(holocron_id: str, title: Optional[str] = None, author: Optional[str] = None,
                    clearance: Optional[str] = None, body: Optional[str] = None) -> object:
    """[PATCH] Amend only the fields you pass, for example fix a typo in the body."""
    fields = {"title": title, "author": author, "clearance": clearance, "body": body}
    return _call("PATCH", f"/holocrons/{holocron_id}", {k: v for k, v in fields.items() if v is not None})


@mcp.tool(annotations=DESTROY)
def delete_holocron(holocron_id: str) -> object:
    """[DELETE] Burn a holocron. It is gone for good."""
    return _call("DELETE", f"/holocrons/{holocron_id}")


@mcp.tool(annotations=DESTROY)
def reset_archives() -> object:
    """[POST] Restore the original archives. Handy between demo runs."""
    return _call("POST", "/admin/reset")


if __name__ == "__main__":
    mcp.run(transport=os.environ.get("MCP_TRANSPORT", "streamable-http"))
