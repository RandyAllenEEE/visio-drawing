# Visio Drawing

A Windows Codex plugin for creating, inspecting, editing, and exporting native Visio drawings. The `visio` skill works from the drawing content and layout you supply. The plugin runs Microsoft's Visio Desktop MCP from NuGet.

## Prerequisites

Use a licensed Visio desktop app and the .NET 10 SDK, version 10.0.100 or later. Confirm `dnx` is on the PATH that Codex sees. Run Codex and Visio in the same signed-in Windows session. The first MCP startup needs access to the official NuGet package. [Microsoft setup instructions](https://support.microsoft.com/en-us/visio/visio-desktop-mcp/set-up-visio-desktop-mcp)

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

The plugin manifest registers one local server and the MCP configuration pins the official package version. A plugin update can advance the pin after startup and drawing checks pass. [Official Visio MCP package](https://www.nuget.org/packages/Microsoft.Visio.Mcp)

Repository materials are released under the [MIT License](LICENSE). Microsoft's Visio application and NuGet package have their own terms. See [Acknowledgements](ACKNOWLEDGEMENTS.md) for the workflow references.
