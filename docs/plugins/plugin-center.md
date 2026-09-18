# Plugin Center

The Plugin Center lists device, tool, TUI, and code helper packages.

## Compatibility

**v1.0.7:** installed/validated describes manifest discovery and presentation.
The app's built-in helpers operate separately; community prompts and command
catalogs are not loaded into chat in this release.

**Development app after v1.0.7:** local entry files are validated and cached in a
background worker. Matching packages contribute advisory data to chat. This
requires a future installer; refreshing the catalog alone cannot upgrade it.

## Status

- Installed: package exists locally.
- Enabled: package passed this app version's validation, not proof of correct commands.
- Available: a public catalog manifest was found; its files are not installed.
- Disabled: invalid package or duplicate ID in the development runtime.
- Beta/unstable: functional limitations, independent of installation status.

Nano automation remains unstable. Vim automation remains beta.
New Docker, systemd, and Git helpers are beta guidance packages, not autonomous
operators. Device recognition and output parsing are not added by a logo/card.

## Trust

Only install reviewed packages. They supply reference data and cannot authorize
changes or bypass Chat/Control and Safe/Free controls. They do not run Perl or XS
inside the app. Data validation reduces failures, but does not guarantee safe
LLM suggestions.

See [installation](installing-plugins.md),
[SDK](https://github.com/atl-terminal/atl-terminal-plugin-sdk), and
[collection](https://github.com/atl-terminal/atl-terminal-plugins).
