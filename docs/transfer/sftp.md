# SFTP Transfer

SFTP transfer is available for SSH connections.

Common workflows:

- local to remote upload
- remote to local download
- remote to remote transfer when supported by the app workflow

## Remote Folder Selection

The remote browser should start from a generic user folder when possible:

- `$HOME`
- the remote account's login directory
- `/tmp` as a fallback for temporary tests

## Safety

Transfers should avoid overwriting files without making the target clear.
