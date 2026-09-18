# Installing Plugins

Check [version compatibility](plugin-center.md) first. The v1.0.7 installer does
not consume community entry-file guidance. The new integration is in development
and needs a future installer.

Refresh Catalog lists available manifests; it is not an installation button.
There is no automatic marketplace install/update or signed plugin distribution.

## Manual Installation

1. Download a reviewed revision from the official plugin collection.
2. Inspect plugin.json, commands.json, prompts.md, and any device rules.
3. Validate the package using the SDK validator.
4. Close ATL Terminal. Back up the existing plugin folder if replacing it.
5. Copy the complete individual plugin folder into the installed app's plugins
   directory, under devices, tools, tui, or code.
6. Reopen the app and inspect the status in Plugins > Plugin Center.

The default Windows install location is:

```text
%LOCALAPPDATA%\Programs\ATL Terminal\plugins
```

A custom installation may use a different directory. Avoid duplicate plugin
IDs, even under different folder names. Do not copy the SDK or an entire
repository into a single plugin directory.

Development builds support Plugins > Reload Plugins without restarting;
reloading is performed in the background. Installed application updates can
replace bundled plugins, so retain community package backups separately.

## Validation

From a checkout of the SDK, with Perl available:

```sh
perl tools/validate_plugin.pl /path/to/plugin/plugin.json
```

This is not an app-native shell command or an instruction to run plugin code.
A declared entry file must exist and pass validation. A missing optional entry
is allowed only when its key is omitted from the manifest.
