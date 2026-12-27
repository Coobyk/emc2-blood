# Emc² Blood Port — Specification Package

This folder is the source-of-truth specification for the Blood port of Emc².

- **Source:** https://github.com/collection-of-things/emc2 at commit
  `e2e05c1` (`main`, 2026-12-26), examined from a clean clone in an analysis
  area outside this repository.
- **License classification:** MIT (`LICENSE` preserved). Open source with
  compatible terms; the port may preserve attribution and notices.
- **Scope:** user-facing desktop inbox parity for the core mail, search,
  sorting, compose, contacts, saved views, Today, local calendar and settings
  behavior, implemented as a Blood native app whose UI is built with BloodUI.
- **Destination:** Coobyk's existing fork `Coobyk/emc2-blood` (it inherited
  public visibility from an earlier fork). No visibility change, CI or release
  was performed; the previous Rust tree is preserved on the `rust-port`
  branch. Ask before any public release action.
- **Upstream stack:** Rust + GPUI desktop app (`desktop/gpui-prototype`), bundled
  Rust mail service (`server-rs`), encrypted SQLite store.
- **Target stack:** Blood (0.0.24) with BloodUI (`bloodui` 0.1.0, pin
  `150b63f09a00503fe28c4d69764e4e62eab9f5c6`).

## Files

| File | Contents |
| --- | --- |
| `01-overview.md` | Product purpose, users, goals, non-goals |
| `02-features.md` | Feature matrix with inputs, behaviour, outputs, errors |
| `03-architecture.md` | Modules, data flow, state, dependencies |
| `04-data-and-formats.md` | Records, configuration, persistence, backups |
| `05-interfaces.md` | UI screens, CLI, MCP tools, keyboard contracts |
| `06-user-flows.md` | Step-by-step journeys and expected results |
| `07-behavior-and-edge-cases.md` | Validation, limits, ordering, error states |
| `08-nonfunctional.md` | Performance, security, privacy, accessibility |
| `09-build-and-install.md` | Original build/run and Blood build/install |
| `10-parity-test-plan.md` | Test cases, fixtures, acceptance criteria |
| `11-assets.md` | Brand and media inventory and redistribution status |

## Glossary

- **Inbox tab** — one of Primary, Social, Promotions, Newsletters,
  Transactions, Updates.
- **Handled** — locally hidden from Inbox without changing provider state.
- **Snooze** — local return time for a message.
- **Teach rule** — an account-scoped sender rule that routes matching mail.
- **Auto Label** — an account-scoped search or plain-language filter that
  applies a label or tab rule.
- **Activity / Attention** — derived views over unread inbox mail.
- **Outbox** — locally queued sends with an undo window or scheduled time.
- **Vault** — the encrypted local workspace file in the Blood port.

## Open questions

- Actual IMAP/SMTP/OAuth provider connectivity requires live credentials and
  network endpoints. The Blood port keeps a provider abstraction and
  implements local synthetic accounts; real provider sync is tracked in
  `PARITY.md` as not yet ported.
- Native screenshots of the GPUI original were not available without building
  and running the Rust app on a GPU-capable display. UI evidence uses BloodUI
  headless layout snapshots and the upstream `DESIGN.md` tokens.
