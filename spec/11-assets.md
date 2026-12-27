# 11 — Assets

## Brand assets

Upstream `collection-of-things/emc2` is MIT licensed and ships its brand kit
in `docs/brand-kit/` and `public/brand/`.

| Asset | Source | Use in port | Redistribution |
| --- | --- | --- | --- |
| `LICENSE` | upstream | attribution | MIT, preserved |
| `assets/brand/lockup-lumen.svg` | upstream `public/brand` | sidebar header (dark) | MIT |
| `assets/brand/lockup-mass.svg` | upstream `public/brand` | sidebar header (light) | MIT |
| `assets/brand/mark.svg` | upstream brand kit | app icon/mark | MIT |

## Icons and fonts

- UI icons in the Blood port are simple vector-free glyphs drawn as text or
  BloodUI shapes; no third-party icon font is bundled.
- The original embeds Geist/Geist Mono. The Blood port uses BloodUI's built-in
  font and system fallback because custom font assets are optional for the
  first parity slice (documented in `PARITY.md`).

## Fixtures

- `assets/fixtures/seed.json` documents the deterministic synthetic mailbox
  seeded by `emc2.seed` (two accounts, 12 messages across categories, drafts,
  contacts, rules, events, commitments). All names use `.test` domains and no
  real personal data.

## Media

No audio, video, models, textures or music assets are used by the Blood port.
Upstream notification sounds are not bundled; the toast behaviour is retained
without audio.
