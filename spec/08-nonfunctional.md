# 08 — Non-functional Requirements

## Performance

- Inbox list up to 500 synthetic rows renders smoothly (BloodUI headless frame
  under 16 ms in the test harness on the sandbox VM).
- Search over 5,000 synthetic messages completes under 100 ms.
- Start-up from an existing vault (5 MB) under 300 ms on a modern laptop.
- Background timers (snooze, outbox) at a 1-second tick; do not block input.

## Security and privacy

- The vault is AES-256-GCM encrypted with a random key; nonce never reused.
- Vault/key files are written 0600 where the OS supports it. The key-file
  fallback is labelled weaker protection.
- Never log credentials, tokens or message bodies in errors.
- MCP is off by default, bound to loopback only, requires a bearer token, and
  approvals create drafts only; sending requires an explicit user Send.
- Unsubscribe destinations are untrusted; block non-https side effects and
  never auto-retry.
- Backups are passphrase-encrypted (Argon2id + AES-256-GCM); wrong passphrase
  fails without leaking data.

## Accessibility and input

- Keyboard reachable controls with visible focus; Escape closes dialogs and
  restores focus.
- Contrast meets WCAG AA for both themes (mirror upstream palettes).
- Reduced-motion setting respected; animations optional.
- Reader text is selectable; lists use real text nodes, not images.

## Platform and offline

- Runs on Linux x64 in the Heaven sandbox for verification; Blood targets
  Windows/macOS/Linux.
- All core flows work offline against the local vault; provider sync is an
  explicit user action when available.
- No web runtime, Electron, Node or browser dependency at runtime.

## Reliability

- Atomic vault writes prevent torn saves; a corrupt vault fails closed with a
  clear error and keeps the `.bak` copy if present.
- Outbox never duplicates sends after crashes.
- Missing optional assets or fonts degrade to defaults without crashing.
