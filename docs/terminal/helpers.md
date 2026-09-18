# Terminal Helpers

Built-in helpers provide deterministic action handling. Data-first plugins
supply guidance; a plugin cannot invent a new host action merely by naming it.

## Code Inspection

Use a code-actions fence with one supported action per line, not JSON:

```code-actions
CODE_TREE .
CODE_FILE README.md 1 80
CODE_SEARCH timeout IN src
```

Also supported: CODE_OVERVIEW, CODE_LANGS, CODE_TODOS, CODE_STRUCTURE,
CODE_SEARCH_REGEX. Literal searches use ripgrep with a bounded Perl fallback;
regex search requires ripgrep. Typical limits are 15 seconds, 2 MiB per file,
200 lines, and 32 KiB output. Truncated results are not exhaustive.

Inspection must not execute project scripts, tests, builds, servers, or
perl -c on untrusted source (BEGIN blocks can execute). File writes are a
separate file-actions protocol requiring Free mode and explicit user intent.

## TUI

- Vim: beta. Prefer deterministic VIM_* actions, fresh numbered buffer evidence,
  and verification. Do not guess line numbers after edits.
- Nano: unstable automation. Prefer manual editing for production files.
- top: supported by the built-in interactive helper.

Launch an editor separately, wait for its screen, then use atl-actions.
Never mix file contents or key names with shell launcher commands.
Do not equate sending a save action with confirmed file contents.

See [plugin behavior and limitations](../plugins/plugin-center.md).
