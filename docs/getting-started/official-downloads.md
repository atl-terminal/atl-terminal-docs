# Official Downloads

Latest public preview: [ATL Terminal v1.0.7](https://github.com/atl-terminal/atl-terminal/releases/tag/v1.0.7).

Assets:

- ATL-Terminal-Setup.exe
- SHA256SUMS.txt
- release.json

No portable ZIP is published for this release. GitHub's automatic source ZIP
and tar.gz are repository snapshots, not runnable application packages.

Verify the installer in PowerShell before running it:

```powershell
Get-FileHash ".\ATL-Terminal-Setup.exe" -Algorithm SHA256
```

Expected SHA256:

```text
2DA86BDB5F3D529567F5800D97BAB5F984B0BCDFA4796A83AB9AC8FEBE4F7333
```

The installer is unsigned; SmartScreen may warn. A matching checksum establishes
file integrity against this published value, not independent publisher identity.

See [release notes](../releases/v1.0.7.md) and [installation](windows-installer.md).
