# Terminal Helpers

Terminal helpers describe how ATL Terminal should work with interactive terminal
programs.

Current helper families:

- TUI helpers
- Code helpers

## TUI Helpers

TUI helpers are for full-screen or interactive terminal apps such as:

- Vim
- GNU nano
- top

They help the app avoid sending plain shell commands while an interactive app is
active.

## Code Helpers

Code helpers are for read-only project inspection and codebase analysis from a
terminal session.

They prefer bounded commands, such as file listing, dependency discovery, and
search.
