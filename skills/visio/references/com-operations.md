# Visio COM operations

Use the Windows Visio object model through PowerShell for stencil authoring, group edits that require COM, master ShapeSheet changes, or exact port operations that the live MCP tools cannot express or verify. Use read-only COM inspection when an MCP edit only needs its exact port checked.

## Bind the files and session

- Resolve the absolute source and output paths before opening either. Bind the drawing to its page and the shape to its page-scoped ID or a confirmed group path. Bind an existing master to its stencil and `NameU`. Resolve ambiguous matches before any write.
- Inspect sources with `Documents.OpenEx` and `visOpenRO`. Use a work copy for edits. Keep macros disabled when reading supplied files. Verify the working document's full path and intended page before editing.
- Track which documents the script opened and whether it owns the Visio instance. Close only those documents. Call `Quit()` only for an instance confirmed to be task-owned and free of other documents. Keep application settings and the active selection out of edits to a shared session.
- Serialize writes to a file. Save and close it in the writing backend before opening it in the other backend. Capture values before closing the document and rebind the document, page, and affected IDs after reopening. After a failure, inspect the work copy and current document state before deciding whether to retry or discard the copy.

[Visio document open flags](https://learn.microsoft.com/en-us/office/vba/api/visio.documents.openex)

## Preserve groups, formulas, and glue

- Before extracting, ungrouping, regrouping, or resizing, record the selected shape IDs, child hierarchy, the connectors' two endpoint shapes and cells, and the relevant ShapeSheet formulas. Identify which connections terminate inside the selection and which need an outer-group port. Move or copy the selected native shapes and their internal connectors together.
- After a group operation, resolve the new shape and row identities before applying edits. Use universal names and `CellsU` / `FormulaU` for ShapeSheet work. Read the controlling formulas and the evaluated geometry before touching dimensions or guards. Keep inherited and guarded formulas unless changing their behavior is part of the request. Check child dimensions, aspect ratios, and port positions after the size change.
- For a named port, find the actual connection-point cell on the intended shape. Glue the connector's `BeginX` or `EndX` to that cell using `GlueTo`. Inspect the resulting `Connects` records to verify both the receiving shape and the target cell. Read the universal cell name from `ToCell.Name`. A missing or ambiguous port stops the edit on the work copy. Verify that the same endpoints remain attached after moving the shape and reopening the drawing.

[Universal ShapeSheet formulas](https://learn.microsoft.com/en-us/office/vba/api/visio.cell.formulau) · [Native glue](https://learn.microsoft.com/en-us/office/vba/api/visio.cell.glueto) · [Shape connections](https://learn.microsoft.com/en-us/office/vba/api/visio.shape.connects)

## Create or update a stencil master

1. Inspect the source stencil or source page read-only and enumerate the relevant masters. Record the display name and stable `NameU` in the target stencil's scope. Treat an existing target `NameU` as a conflict unless the task explicitly identifies it as the master to update.
2. Open the intended master for edit using `Master.Open`. Populate the editing object with the selected native shapes and connectors, or change the requested cells. Finish the master edit with `Close`. Apply the structure and glue checks before saving the stencil work copy.
3. Save the `.vssx`, close it, and reopen it read-only. Resolve the master by `Masters.ItemU` and drop it into a clean drawing. Verify editable children, internal connectors, and outer ports. For a visually sensitive edit, compare a preview at the same scale before and after.
4. When the validated stencil is in a Visio-registered location, run `manage_visio` with `action="update_index"` and check the returned indexing failures. Use `content_search` scoped to that stencil, then pass the result's `masterId` and its matching `path` together when placing the master with MCP. Read back the placed shape and use COM to inspect exact endpoint cells when needed.

[Master edit lifetime](https://learn.microsoft.com/en-us/office/vba/api/visio.master.open) · [Placing native objects](https://learn.microsoft.com/en-us/office/vba/api/visio.master.drop) · [MCP custom content](https://microsoft.github.io/Visio-Desktop-MCP-Server/custom-content/)

## Upstream examples

- Visiomaster's environment check and master enumerator are reusable as-is in an isolated Windows session with a licensed Visio install. Run the pinned Python scripts against test copies in a temporary environment. Both change application state and can quit Visio. Read the enumerator's JSON errors as well as the process exit code. [Environment check](https://github.com/Rss3208/Visiomaster/blob/0d49002c542dd8948d63a6e2a0c167006b04240e/scripts/check_visio_env.py) · [Master enumeration](https://github.com/Rss3208/Visiomaster/blob/0d49002c542dd8948d63a6e2a0c167006b04240e/scripts/enumerate_visio_masters.py)
- VisioAutomation demonstrates finding and dropping masters and querying or changing ShapeSheet cells. For before-and-after previews with COM, use the page-scoped PNG or SVG export pattern from `codex-visio-paper-figure-skill`. [Stencil and master examples](https://github.com/saveenr/VisioAutomation/blob/8499f40146d1586664de77b50da011230cb55d63/VisioAutomation_2010/VSamples.Docs/Samples/Docs/StencilsAndMasters.cs) · [ShapeSheet examples](https://github.com/saveenr/VisioAutomation/blob/8499f40146d1586664de77b50da011230cb55d63/VisioAutomation_2010/VSamples.Docs/Samples/Docs/shapesheet/ModifyTheShapesheet.cs) · [Page export](https://github.com/pengjunchi0/codex-visio-paper-figure-skill/blob/bd6e7d22c2494b17cd13c8e1b17afb3567e4a7f6/scripts/visio_export_formats.ps1)
