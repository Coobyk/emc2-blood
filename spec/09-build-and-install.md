# 09 — Build and Install

## Upstream (reference)

Rust 1.99.1 workspace:
`cargo run -p emc2-app --locked`; server and GPUI prototype live in
`server-rs/` and `desktop/gpui-prototype/`. Release artifacts are built per
platform by the upstream workflow.

## Blood port

Toolchain: Blood 0.0.24 (pin via `workspace.blood` at review time or use local
0.0.24). Dependencies are pinned in `package.lock`; BloodUI is fetched from Git.

```sh
blood pkg fetch
blood check
blood test
blood build emc2app.main -o dist/emc2
blood build emc2cli.main -o dist/emc2-cli
```

Run the desktop app:

```sh
./dist/emc2 --profile /tmp/emc2-profile
```

Run the CLI:

```sh
./dist/emc2-cli --profile /tmp/emc2-profile status
./dist/emc2-cli --profile /tmp/emc2-profile list --view inbox
```

All compile/test work must run inside a Heaven sandbox:

```sh
hvn sandbox create small --name emc2-blood --idle-timeout 10m
hvn sandbox upload emc2-blood /work/emc2 /home/servitrum/Projects/emc2
hvn sandbox exec emc2-blood -- sh -c 'cd /work/emc2 && blood pkg fetch && blood check && blood test'
hvn sandbox delete emc2-blood
```

## Profile and vault

- Default data path: `$XDG_DATA_HOME/emc2-blood` or
  `~/.local/share/emc2-blood`.
- `--profile DIR` isolates test and development data.
- First run seeds synthetic accounts and mail; delete the profile to reset.

## Distribution

No release artifacts, CI workflows or packages are added before Coobyk's review
approval. A source build from this checkout is the current install path.
