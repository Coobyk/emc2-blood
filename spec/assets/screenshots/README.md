# Screenshots

No native screenshots are stored for this port. The Heaven sandbox image used
for verification ships a Blood UI host built without XCB/Wayland headers, so
the native window could not be opened (`native window host unavailable`).
Upstream GPUI screenshots were also not captured because running the Rust
GPUI app requires a GPU-capable display.

UI parity evidence instead consists of:

- the upstream `DESIGN.md` palette/geometry transcribed into
  `packages/emc2-app/view.blood`;
- BloodUI headless render and hit-test tests in
  `packages/emc2-app/app_tests.blood` for every primary page, row click,
  compose typing, search, keyboard selection and the command palette.
