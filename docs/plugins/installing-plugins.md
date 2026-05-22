# Installing Plugins

Plugin installation workflow may vary by release.

General plugin folder structure:

```text
plugins/
  devices/
  tools/
  tui/
  code/
```

Each plugin folder should contain a `plugin.json` manifest and any referenced
data files.

## Validate Before Use

Use the SDK validator for development:

```bat
perl tools\validate_plugin.pl path\to\plugin.json
```

Use the curated plugins validator for plugin collections:

```bat
perl tools\validate_all.pl
```
