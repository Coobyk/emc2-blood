# 07 — Behaviour and Edge Cases

## Validation and errors

- Search: unbalanced quote, unknown `is:` value, malformed date or empty field
  value rejects the whole query with `Invalid search. Check quotes, fields, and
  dates.` (CLI exit 1, MCP `isError` with `MCP_INVALID_QUERY`).
- Search query length over 8192 characters is rejected.
- Compose requires at least one valid recipient; malformed addresses reject
  with a field error and retain input.
- Attachment limit: 20 files and 25 MiB total; oversize rejects before sending.
- Backup passphrase shorter than 12 characters is rejected; wrong passphrase
  reports a single error without revealing data; oversized files rejected.
- Accounts: blank rename restores the address; removing an account removes
  its rules, drafts and project links; saved views/history referencing it fail
  closed.
- Calendar: invalid date/time or end before start rejects; timezone/DST uses
  local civil time; date-only events do not shift days.

## Search semantics

- Matching is case- and accent-insensitive.
- Words match anywhere in sender, recipients, subject or body.
- Exact phrases, field values, addresses and exclusions never tolerate typos.
- Plain unquoted words of 4+ characters tolerate one edit distance only when
  no exact match exists; the result reports `typos: true`.
- `before:` excludes the named day; `after:` includes it; both are UTC midnight.
- Read/pin predicates and `has:attachment` exclude drafts.
- `filename:` and `has:attachment` use stored attachment names only.
- Contradictory filters produce an empty result, not an error.

## Ordering and selection

- Default sort is newest first by message date; stable for equal dates.
- Selection moves with visible rows; removing the selected row selects the
  next available row or clears selection.
- Up/Down in the closed list moves selection without opening; editors and the
  reader keep their arrow behaviour.
- Undo restores exact previous state including snooze/pin/handled fields.

## Snooze and handled

- Snoozed mail stays out of Inbox until `snoozedUntil`; it returns to its
  category automatically when due.
- Unsnooze restores it immediately.
- Handled mail is only local; a new reply arrives as its own inbox message.
- Autopilot never applies before the first import is complete.

## Outbox and undo send

- Send with delay 0 submits immediately; delay 5/10/30 queues and shows Undo.
- Undo cancels the pending item and restores the draft snapshot byte-for-byte.
- Submitting an item marks an in-progress attempt; a restart with an
  in-progress or unknown item requires explicit review and never auto-retries.
- Scheduled items due while the app was not running are marked `missed` for
  review, not sent.
- Delivery success with failed Sent copy shows a warning; the user must check
  before re-sending.

## Privacy

- Privacy masks account names/addresses, message participants and occurrences
  of those names in subject/preview/body; quoted reply text is hidden.
- Image-like links containing private names/addresses are blocked.
- Unsubscribe in privacy mode requires revealing the destination first.
- Privacy never modifies stored data.

## Rules and sorting

- Manual category override wins over sender rules; rules win over automatic
  sorting; user can reset a message with "Use sorting rules".
- Teach preview is account-scoped and literal; applying to existing matches is
  opt-in.
- Removing a rule reapplies local sorting to previously affected mail.
- Rule order is deterministic (per-account order field); paused rules stop
  future matches and keep existing labels.
- Auto label preview uses at most 10 recent Inbox emails and refuses stale
  previews.

## Contacts

- Imports preserve existing contacts and never overwrite an existing address.
- CSV requires a header row with name and email columns (common Google, Yahoo
  and Outlook variants accepted); malformed rows are skipped and reported.
- vCard accepts `BEGIN:VCARD` blocks with `FN` and `EMAIL`; missing required
  fields produce a counted skip, not a partial write.
- Account-scoped: importing into one account does not create duplicates in
  another.

## Unsubscribe

- `List-Unsubscribe` destinations are reviewed before acting.
- Only `https` (and `mailto`, or a manual `http(s)` browser link) are
  supported; `javascript:`, `data:`, malformed URLs and opaque schemes are
  blocked.
- No automatic retries on uncertain outcomes.
- Accepted requests are reported as accepted, not as guaranteed subscription
  cancellation.
