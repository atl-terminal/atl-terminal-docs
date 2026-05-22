# Chat and Control Modes

ATL Terminal can support different LLM interaction modes.

## Chat

Chat mode is for explanation, planning, and interpretation.

## Control

Control mode can send commands to the active terminal according to the app's
safety rules.

## Auto or Complex Modes

Auto-style modes can continue after command output is available. Complex modes
should be patient, avoid loops, and stop when the task is complete.

## Safety

Destructive actions should require confirmation even when an automated mode is
enabled.
