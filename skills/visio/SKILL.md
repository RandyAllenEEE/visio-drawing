---
name: visio
description: Create, inspect, edit, validate, save, and export native Microsoft Visio drawings on Windows. Use for Visio pages, shapes, connectors, containers, custom .vssx stencils, and master maintenance.
---

# Visio Drawing

Use the drawing content, relationships, and layout supplied by the caller. Use native Visio objects and preserve existing formatting during local edits unless the task specifies a change.

## Bind the task to a drawing

- Use the tools exposed by the plugin's Microsoft Visio Desktop MCP server. If unavailable, check for licensed desktop Visio, a compatible .NET 10 SDK identified by the [plugin launcher](../../README.md#prerequisites), and a shared signed-in Windows session. [Microsoft setup guide](https://support.microsoft.com/en-us/visio/visio-desktop-mcp/set-up-visio-desktop-mcp)
- Open or create the intended document with `manage_document` and keep its returned `diagramId`. Use `getActivePage` only for a request about the current page. For an existing drawing, confirm the selected page and work on an authorized copy when preserving the source.
- Scope `read_diagram` to the requested pages or objects. For a page baseline, use `target.kind="pages"` with `target.pages` and request geometry or formatting when it affects the work. Follow any returned `nextChunkOffset` before treating that scope as complete. Rebind the document and read IDs again after reopening.

## Choose MCP or COM

Use the plugin's official MCP for ordinary drawing work, page edits, placing existing masters, and exports. Read [COM operations](references/com-operations.md) for creating or updating `.vssx` stencils, extracting or regrouping shapes for a master, changing a master's ShapeSheet, and exact port glue when the live MCP schema cannot express or verify it. Use COM read-only when only the port needs verification.

## Place and size shapes

When placement or size is open to choice, prefer values that are easy to reuse and edit in the drawing’s units. Reuse alignment coordinates and peer dimensions where they fit. Keep existing or more precise values when they give a better layout or preserve proportions, spacing, or port alignment.

## Create a page

1. Resolve the intended masters with `content_search`. Copy the selected `masterId` into `NameU` and, when supplying `StencilPath`, use the `path` from that same result.
2. Read `get_visual_model_schema`. Set placement and size before assembling the Visual Model. For multiple specified panels, read [placing within panels](references/operations.md#place-within-supplied-panels) to convert local coordinates into page inches. Match the supplied objects, directed relationships, and container members to stable IDs. Use `Relationships.Connects` for attached connectors and `Relationships.Contains` for native membership.
3. Pass the JSON-encoded Visual Model to `create_diagram` on the selected page. For an explicitly specified layout, pass `autoLayout="off"` and `finish=false` with the same call.

## Edit an existing page

1. Read the target and affected neighbors before changing them. Use the returned stable shape and connector IDs. For ambiguous labels, resolve identity through the page and neighboring connections.
2. Patch only requested fields with `update_diagram`. Keep layout and formatting at their baseline values unless the request changes them. For an inline insertion, reconnect, or other dependent batch, read [local edit sequence](references/operations.md#apply-a-dependent-local-edit).
3. Inspect the action results and real drawing state before retrying a failed or timed-out batch. For named connection points, check the live schema and use the COM guidance when exact glue needs a write or verification. For prescribed connector bends, report any detail the tools cannot express or verify.

## Verify and deliver

- **Structure.** Compare actual objects, edge endpoints and direction, and container members with the stated requirements. When a connector should attach at both ends, confirm `glueStatus="both"` in readback. Compare affected neighbors with the baseline after local edits.
- **Appearance.** Run `validate_diagram` on the intended pages, inspect its coverage and findings, and review the exported preview for visually sensitive edits. For multi-panel work, compare each affected region with its baseline.
- Save explicitly with `manage_document` to the authorized path. Export requested pages and formats separately. Set `overwrite=false` for exports unless replacement is authorized. Verify the output files and report their returned paths.
- For a deliverable that must remain editable after save, reopen the file and verify its native objects and connections. Report the pages changed, checks performed, and unresolved details.

[Official tool reference](https://microsoft.github.io/Visio-Desktop-MCP-Server/tools/) · [Visual Model](https://microsoft.github.io/Visio-Desktop-MCP-Server/tools/visual-model/)
