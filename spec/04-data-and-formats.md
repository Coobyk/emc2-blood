# 04 — Data and Formats

## Upstream storage (reference)

- AES-256-GCM encrypted records in `mail.sqlite`; row keys (`kind`, `id`) and
  counts are cleartext; `PRAGMA secure_delete = ON`; 0600 file permissions.
- Profile paths: `%APPDATA%\Emc²` (Windows),
  `~/Library/Application Support/Emc2 GPUI` (macOS),
  `$XDG_DATA_HOME/emc2-gpui` (Linux).
- Encryption key from OS keychain/Secret Service, or a 0600 Linux local key.

## Blood port vault

The Blood port uses one encrypted JSON vault per profile:

- Default profile: `$XDG_DATA_HOME/emc2-blood` or `~/.local/share/emc2-blood`.
- `--profile DIR` selects an isolated profile.
- Files:
  - `vault.enc` — magic `EMC2B1`, 24-byte random nonce, AES-256-GCM sealed
    UTF-8 JSON payload with AAD `emc2-vault-v1`.
  - `key.enc` — 32-byte random key; on Linux stored with mode `0600` next to
    the vault (local-key fallback, equivalent to upstream's weaker-protection
    path) and a persistent warning is shown in About.
- Writes are atomic (write temp file, then replace) and best-effort on failure
  retain the previous vault.
- JSON booleans/numbers/strings must round-trip exactly across restart.

## Records (JSON shapes)

```json
{
  "version": 1,
  "nextId": 1000,
  "accounts": [{
    "id": "acc_1", "name": "Work", "address": "work@example.test",
    "provider": "imap", "color": 1, "unified": true
  }],
  "messages": [{
    "id": "msg_1", "accountId": "acc_1", "threadId": "thr_1",
    "direction": "received", "mailbox": "inbox",
    "fromName": "Ada", "fromEmail": "ada@example.test",
    "to": "you@example.test", "cc": "",
    "subject": "Quarterly plan", "snippet": "Here is the plan",
    "body": "Here is the plan...", "date": 1790000000000,
    "category": "primary", "read": false, "pinned": false,
    "important": true, "handled": false, "handledBy": "",
    "handledReason": "", "snoozedUntil": null,
    "labels": [], "attachments": [],
    "unsubscribe": null, "messageId": "<1@example.test>"
  }],
  "drafts": [{
    "id": "draft_1", "accountId": "acc_1", "to": "", "cc": "", "bcc": "",
    "subject": "", "body": "", "inReplyTo": "", "attachments": [],
    "updatedAt": 1790000000000
  }],
  "rules": [{
    "id": "rule_1", "accountId": "acc_1", "sender": "ada@example.test",
    "condition": "", "tab": "updates", "label": "", "enabled": true,
    "futureOnly": true, "order": 1
  }],
  "savedViews": [{
    "id": "view_1", "name": "Unread work", "query": "is:unread",
    "accountId": "", "mailbox": "inbox", "tab": "all", "pinned": false,
    "sort": "newest"
  }],
  "contacts": [{
    "id": "con_1", "accountId": "acc_1", "name": "Ada", "email": "ada@example.test"
  }],
  "templates": [{ "id": "tpl_1", "name": "Follow up", "body": "..." }],
  "signatures": [{ "id": "sig_1", "accountId": "acc_1", "body": "--\nName" }],
  "events": [{
    "id": "evt_1", "title": "Review", "date": "2026-12-27",
    "allDay": true, "startMin": 0, "endMin": 0, "notes": "",
    "followUp": "", "accountId": "acc_1", "sourceMessageId": ""
  }],
  "commitments": [{
    "id": "cmt_1", "title": "Send proposal", "state": "open",
    "accountId": "acc_1", "sourceMessageId": "msg_1",
    "reason": "Needs reply", "createdAt": 1790000000000
  }],
  "outbox": [{
    "id": "out_1", "accountId": "acc_1", "to": "", "cc": "", "bcc": "",
    "subject": "", "body": "", "sendAt": 1790000000000,
    "status": "pending", "draftSnapshot": {}, "lastError": ""
  }],
  "settings": {
    "openingView": "today", "density": "comfortable",
    "appearance": "system", "designSystem": "minimal", "accent": "blue",
    "privacy": false, "undoDelay": 10, "notifySound": true,
    "layout": "split", "doubleClickOpens": true, "closeHandled": false
  },
  "privacyWords": []
}
```

## Search query grammar

Runs of unquoted whitespace separate tokens. A token may begin with `-` to
exclude. Quotes group phrases. Field prefixes: `from:`, `to:`, `subject:`,
`body:`, `account:`, `is:read`, `is:unread`, `is:pinned`, `has:attachment`,
`filename:`, `before:YYYY-MM-DD`, `after:YYYY-MM-DD`. A malformed query fails
with `Invalid search. Check quotes, fields, and dates.` and must not execute.

Date boundaries are UTC midnight: `before` excludes that day and later;
`after` includes that day and later.

## Backup format

`emc2-backup-v1`: JSON header with salt, nonce, KDF params and sealed payload
(Argon2id + AES-256-GCM). The payload includes inbox state, projects,
commitments, decisions, rules, templates, signatures, drafts, saved views and
labels. It excludes settings, contacts, credentials, MCP tokens and cached
message bodies.
