# 06 — User Flows

Screenshots of the original GPUI build were not captured (see README open
questions). Each flow names the BloodUI headless test that proves the state
and the CLI check that proves the data contract.

## 1. First launch

1. Load profile; if absent, create the encrypted vault and seed two synthetic
   accounts and a synthetic inbox.
2. Open to Today (default). Sidebar shows accounts, unread counts and pinned
   views.
3. A local-key warning appears in About when the fallback key file is used.

Checks: `emc2 status`, `blood test -k first_launch`.

## 2. Browse and read mail

1. Select Inbox and a category tab (Primary default).
2. Rows show unread dot, importance marker, sender, subject, snippet and time.
3. Click or `o`/Enter opens the message; opening marks it read.
4. `j`/`k` move selection; Escape returns to the list.
5. Toggle Privacy: names/addresses mask; quoted text hides.

Checks: `emc2 list --view inbox`, `emc2 read ID`, UI test `open_and_read`.

## 3. Search

1. `/` focuses the search field; typing a new query switches to All cached.
2. `from:ada is:unread after:2026-01-01 -subject:newsletter` filters.
3. No results shows the empty search state; close search restores the prior
   view.

Checks: `emc2 search 'from:ada is:unread'`, UI test `search_filters`.

## 4. Organize mail

1. `e` archives (Undo toast); `s` pins; `b` opens snooze presets (Later today,
   Tomorrow, Next week, custom); `u` toggles read.
2. Move to tab: select tab; optional "also for future mail from this sender"
   creates a teach rule.
3. Handled hides mail from Inbox; Handled list shows who/why with Return.
4. Undo from toast restores the pre-action snapshot.

Checks: `emc2 archive ID`, `emc2 pin ID`, `emc2 snooze ID 60`,
`emc2 move ID updates`, UI test `mail_actions`.

## 5. Compose, undo send and send later

1. `c` opens Compose. From defaults to the active account; signature inserted.
2. Type To/Subject/Body; draft autosaves on each change.
3. Insert a template: appended to body; fills subject only when empty.
4. Send with undo delay 10s: toast countdown; Undo restores the exact draft;
   otherwise the item submits once to Sent and appears in Sent.
5. Schedule send: appears in Scheduled; edit/cancel/reschedule.
6. A pending or unknown item after restart shows review state and is never
   resent automatically.

Checks: `emc2 compose --to ... --send`, `emc2 outbox`,
UI tests `compose_undo`, `scheduled_review`.

## 6. Saved views and commands

1. Filter/search, Save view, name it.
2. Commands palette (Ctrl/Cmd+K) opens/renames/deletes views and runs actions.
3. Opening a view whose account was removed fails with a clear message.

Checks: `emc2 views`, UI test `saved_views`.

## 7. Contacts and import

1. Contacts page lists saved contacts and recent recipients; account filter
   applies to both.
2. Import contacts: select account and CSV/vCard file, preview rows, confirm.
3. Existing addresses are preserved; malformed input reports an error before
   writing.

Checks: `emc2 contacts --import FILE --preview`, UI test `contacts_import`.

## 8. Today and calendar

1. Quick Track a message as a commitment; it appears in Open.
2. Complete/cancel/reopen explicitly; evidence opens the source message.
3. Calendar month/agenda view; add date-only or timed event; conflicts on the
   same date/time are flagged; follow-up times stay local.

Checks: `emc2 today --add ...`, `emc2 calendar --add ...`, UI tests
`today_flow`, `calendar_flow`.

## 9. Settings and backup

1. Change appearance (System/Light/Dark, design system, accent), density,
   opening view, undo delay, privacy words.
2. Export encrypted backup with a passphrase ≥12; preview counts; merge into
   another profile without deleting existing records.

Checks: `emc2 settings`, `emc2 export-backup`, `emc2 import-backup --preview`.
