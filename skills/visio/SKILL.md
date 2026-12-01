---
name: visio
description: Create, inspect, make targeted edits to, validate, save, or export native Microsoft Visio .vsdx drawings on Windows using Visio Desktop MCP. Use for requests to work on Visio pages, masters, shapes, connectors, or containers.
---

# Visio Drawing

Use the drawing content, relationships, and layout supplied by the caller. Use native Visio objects and preserve existing formatting during local edits unless the task specifies a change.

## Bind the task to a drawing

- Use the tools exposed by the plugin's Microsoft Visio Desktop MCP server. If unavailable, check for a licensed desktop Visio installation, the .NET 10 SDK and `dnx` on the Codex host's PATH, and a shared signed-in Windows session. Use the [Microsoft setup guide](https://support.microsoft.com/en-us/visio/visio-desktop-mcp/set-up-visio-desktop-mcp) for startup diagnosis.
- Identify the exact source or destination and pages. Use `manage_document` to open the intended existing drawing or create a new one. Keep the returned `diagramId` for that open drawing. After reopening, use the ID returned by that open call.
- For edits that preserve the source, work on an authorized copy. For inspection, scope `read_diagram` to the requested page or objects. If the read returns an artifact and a continuation offset, retrieve the outstanding chunks before treating that scope as complete. The read reflects unsaved edits.

## Create a page

1. Look up the needed masters with `content_search`. Copy the matched result's masterId into NameU and use its matching path if you supply StencilPath. Confirm exact masters for any requested template or icon.
2. Read `get_visual_model_schema` before building the request. Pass `create_diagram` the JSON-encoded Visual Model for the selected page. Give objects stable IDs and express directed connections and container membership with `Relationships.Connects` and `Relationships.Contains`.
3. Use explicit position and size when the caller specifies them. Geometry uses inches. Set `autoLayout` to `off` and `finish` to `false` to preserve deliberately specified geometry and typography. Use a native connector for a relationship that should follow its shapes during editing.

## Edit an existing page

1. Read the objects and connections in scope. Use the stable shape and connector IDs returned by the server. If a label matches several shapes, resolve it by page, context, and neighboring connections before editing.
2. Submit only the needed `update_diagram` operations. When inserting a matching module, `addNode.styleFrom` can inherit the size and style fields left unset from a peer on the same page. Update an existing edge in place when its endpoints, text, or style are the intended change.
3. Inspect the action results and read back the edited area and affected neighbors. After a partial failure or timeout, read the actual drawing before retrying any operations. Unsupported nested fields can be ignored by the server. For a particular named connection point or fixed connector bend, check the live schema and report any detail it cannot express or verify.

## Verify and deliver

- Compare text, edge direction and endpoints, container membership, and relevant untouched geometry with the source or agreed changes. Use `validate_diagram` to check visual defects and review which checks ran. Inspect a rendered preview when layout or editability is part of the deliverable.
- Save explicitly with `manage_document`, using the authorized path. Export the requested pages and formats separately, using unused paths or explicit overwrite authorization. Check output files and use the returned paths in the handoff.
- When proving saved editability, reopen the saved file and check its native objects and connections. Report the edited pages, checks performed, and any unresolved or unverified details.

[Official tool reference](https://microsoft.github.io/Visio-Desktop-MCP-Server/tools/) · [Visual Model](https://microsoft.github.io/Visio-Desktop-MCP-Server/tools/visual-model/)
