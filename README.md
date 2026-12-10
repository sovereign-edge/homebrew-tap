# Sovereign Edge Homebrew tap

Formulae and casks for Sovereign Edge Inc. software on macOS.

```sh
brew tap sovereign-edge/tap
brew trust sovereign-edge/tap
brew install caffeinate-toggle
```

Current Homebrew only loads formulae and casks from a tap you have trusted, which is what `brew trust` does.

| Name | Kind | What it is |
| --- | --- | --- |
| `caffeinate-toggle` | formula | Menu bar switch for the macOS `caffeinate` command. Built on your Mac. |
| `unlist` | formula | Local personal-data exposure monitor and removal tool: CLI and MCP server. |
| `photo-geolocator` | cask | Photo Geolocation Workbench. Apple silicon only. |
| `casework` | cask | Scoped collection and face-clustering investigative workbench. Apple silicon only. |

## Casks and Gatekeeper

The cask apps are ad-hoc signed and not notarised by Apple, so macOS blocks their first launch. Each cask prints
how to allow it. The formulae are built or installed locally and are not affected.

## Licence

Each program has its own licence in its own repository.
