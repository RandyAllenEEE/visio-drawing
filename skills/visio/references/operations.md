# Visio operations

## Place within supplied panels

Use the requested page size and panel bounds. For each shape, convert the caller's panel-local location to the Visio page coordinates used by `PinX` and `PinY`. Measurements sent to the Visual Model are in inches.

For a panel with lower-left page coordinates `(left, bottom)`, dimensions `(width, height)`, and a shape center specified as normalized coordinates `(u, v)` from the panel's top-left, use `PinX = left + u * width` and `PinY = bottom + (1 - v) * height`. Use positions and sizes already given in page inches directly. Read back the shape geometry and verify it remains in its intended panel.

## Apply a dependent local edit

For an insert on an existing connection, read the page and identify the two endpoint shapes, the edge, and any peer whose size and formatting should be reused. Record the target and neighboring objects or export a baseline preview when the task depends on precise layout.

The following operation array inserts one module, retargets an existing connector, and makes one new attached connector. Obtain IDs, master, stencil, and coordinates from the live drawing and the requested placement.

```json
[
  {
    "op": "addNode",
    "shape": {
      "ID": "new-module",
      "NameU": "<selected masterId>",
      "StencilPath": "<matching stencil path>",
      "Text": "New module",
      "PinX": 7.5,
      "PinY": 3
    },
    "styleFrom": "<same-page peer ID>"
  },
  {
    "op": "updateEdge",
    "id": "<existing edge ID>",
    "patch": { "target": "new-module" }
  },
  {
    "op": "addEdge",
    "connection": {
      "ID": "new-module-to-target",
      "source": "new-module",
      "target": "<original target ID>"
    }
  }
]
```

Encode the array as the `operations` string for `update_diagram` and pass the retained `diagramId`, selected `page`, and `options.atomic=true`. This requests a rollback if an operation fails. Inspect any failure and rollback result, then read the live page before correcting or retrying a batch.

Compare both affected connectors and their actual attachments with the request. Check unchanged neighbors against the original IDs, dimensions, and connections relevant to the edit. Keep these comparisons distinct from visual findings in the exported preview.

[Official page edits](https://microsoft.github.io/Visio-Desktop-MCP-Server/tools/update-diagram/) · [Official readback](https://microsoft.github.io/Visio-Desktop-MCP-Server/tools/read-diagram/)
