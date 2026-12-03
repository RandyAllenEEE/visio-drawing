# Visio Drawing

A Windows Codex plugin for creating, inspecting, editing, and exporting native Visio drawings. The `visio` skill works from the drawing content and layout you supply. The plugin runs Microsoft's Visio Desktop MCP from NuGet.

## Prerequisites

Use a licensed Visio desktop app and the .NET 10 SDK, version 10.0.100 or later. The bundled Windows launcher finds a compatible SDK in the usual user and system locations or on PATH. Set DOTNET_ROOT to the SDK installation directory for a custom location. Run Codex and Visio in the same signed-in Windows session. The first MCP startup needs access to the official NuGet package. [Microsoft setup instructions](https://support.microsoft.com/en-us/visio/visio-desktop-mcp/set-up-visio-desktop-mcp)

## Install from Git

Once the repository is available on GitHub, subscribe to its marketplace and install the plugin.

```powershell
codex plugin marketplace add RandyAllenEEE/visio-drawing
codex plugin add visio@visio-drawing
```

To test a local checkout, run `codex plugin marketplace add .` from the repository root, then run the same plugin add command. Start a new Codex session after installing.

Refresh a Git subscription with `codex plugin marketplace upgrade visio-drawing`, then run `codex plugin add visio@visio-drawing` and start a new session.

## Use Visio Drawing

- Create a native Visio drawing from a supplied set of shapes, layout, and connections.
- Inspect a page and report the endpoints of its connectors.
- Change specific shapes or connections in a copy of an existing drawing and verify the result.
- Export selected pages and save the editable `.vsdx` when requested.
- Use the [COM operations guide](skills/visio/references/com-operations.md) for custom stencil authoring, master ShapeSheet edits, group operations, and exact port glue.

The plugin manifest registers one local server and the MCP configuration pins the official package version. A plugin update can advance the pin after startup and drawing checks pass. [Official Visio MCP package](https://www.nuget.org/packages/Microsoft.Visio.Mcp)

The plugin Skill and configuration are released under the [MIT License](LICENSE). The Microsoft Visio application, app icon, and NuGet package remain Microsoft assets. See [Acknowledgements](ACKNOWLEDGEMENTS.md) for the workflow references.

## Acknowledgements

- [Visiomaster at `0d49002`](https://github.com/Rss3208/Visiomaster/tree/0d49002c542dd8948d63a6e2a0c167006b04240e/scripts) informed structural and visual checks. Its `check_visio_env.py` and `enumerate_visio_masters.py` are used unchanged for isolated acceptance.
- [VisioAutomation at `8499f40`](https://github.com/saveenr/VisioAutomation/tree/8499f40146d1586664de77b50da011230cb55d63/VisioAutomation_2010/VSamples.Docs/Samples/Docs) provides the original `StencilsAndMasters.cs` and `ModifyTheShapesheet.cs` examples for object and cell operations.
- [codex-visio-paper-figure-skill at `bd6e7d2`](https://github.com/pengjunchi0/codex-visio-paper-figure-skill/tree/bd6e7d22c2494b17cd13c8e1b17afb3567e4a7f6) informed page and panel coordinates and visual baselines. Its `visio_export_formats.ps1` illustrates page-scoped COM previews.
- [draw.io MCP](https://github.com/jgraph/drawio-mcp) informed the short, operation-based workflow around native editable documents and distinct exports.
- [deermiya/visio-skill](https://github.com/deermiya/visio-skill) informed the attached-connector behavior checked through the official Visio MCP.
- The app icon is sourced from the local Microsoft Visio installation and belongs to Microsoft.
