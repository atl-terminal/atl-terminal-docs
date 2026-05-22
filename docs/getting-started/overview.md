# What is ATL Terminal?

ATL Terminal is a Windows-first SSH and Telnet terminal for operators who work
across servers, network devices, jump hosts, and troubleshooting workflows.

## Core Capabilities

- Multiple terminal sessions in one window
- SSH and Telnet connection profiles
- Saved connection details
- Optional LLM chat for terminal help
- Control modes for suggested command execution
- Terminal helpers for interactive tools
- SFTP file transfer for SSH connections
- Plugin Center for devices, tools, TUI helpers, and code helpers

## Intended Users

- network engineers
- system administrators
- DevOps engineers
- cloud operators
- security teams
- developers working over SSH

## Public Plugin Model

ATL Terminal plugins are data-first. They describe commands, prompt guidance,
device rules, UI metadata, and safe behavior. They should not run code inside
ATL Terminal.

Public plugin resources:

- [Plugin SDK](https://github.com/atl-terminal/atl-terminal-plugin-sdk)
- [Curated Plugins](https://github.com/atl-terminal/atl-terminal-plugins)
