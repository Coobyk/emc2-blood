# 01 — Overview

## Problem

People with several email accounts switch between web clients and miss messages.
Emc² aggregates Gmail, iCloud, Fastmail, Yahoo and custom IMAP accounts into
one keyboard-driven desktop inbox with categories, teachable sorting, local
snooze/pin and a focused reading pane.

## Target users

- Desktop users (Windows, macOS, Linux) who want one unified inbox.
- Keyboard-first users who organize mail quickly.
- Privacy-conscious users: local-only snooze, pin, handled and search; optional
  AI sorting and an opt-in MCP endpoint.

## Goals

1. One inbox across accounts with Primary, Social, Promotions, Newsletters,
   Transactions and Updates tabs.
2. Read, search, reply, archive, pin, snooze, handle and categorize mail.
3. Local sorting that works without any AI service; teachable sender rules.
4. Compose with templates, per-account signatures, attachments, undo send and
   send later.
5. Saved searches, contacts, local calendar events and manually confirmed work.
6. A native BloodUI interface with light/dark modes, density, keyboard
   navigation and a command palette.
7. Encrypted local persistence and an encrypted workspace backup.

## Non-goals

- Reimplementing the Electron/Node history; the Blood port is native.
- A web interface or browser runtime.
- Publishing an app store release, notarization or auto-update distribution.
- Phone/Tailscale access, Google Calendar write sync, sender-logo BIMI
  resolution, or the native mime/formatted reader in the first parity slice.
