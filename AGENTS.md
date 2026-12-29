Agent7: read Agents7.md first.

# AGENTS.md — couchy

## What this is
Couchy — Convenient Utility to get and update CouchDB data. Rust CLI + GUI (eframe/egui).

## Stack
- Rust (edition 2024)
- eframe/egui (GUI)
- couch_rs (CouchDB client)
- clap (CLI args)
- tokio (async runtime)
- arboard (clipboard read for Edit → Paste)

## Build
```bash
cargo build --release
```

## Run
- GUI: `./run.sh` or `cargo run`
- CLI: `cargo run -- --nox 1` (see `Args` in `src/config.rs`)

## Structure
- `src/main.rs` — entry point, GUI + CLI dispatch
- `src/config.rs` — config loading, CLI args
- `src/lib.rs` — library root
- `src/view.rs` — CouchDB view operations
- `make_deb/src/` — Debian packaging source; `Cargo.toml`, `src`, `pages` and `.cargo`
  are symlinks to the repo root, so include_bytes assets resolve during the build.
  `debian/rules` sets `CARGO_TARGET_DIR` to its own `target/` and `debian/install`
  installs `target/release/couchy` into `/usr/bin`. Copied from `github/ct`.

## Modes
- AppMode: Server / Dbs / Docs / Users / Settings.
- Docs is a submode reached by selecting a database in Dbs.
- Left panel has a mode selector above the Connections list.
- Central panel and command pane render from AppMode.

## User provisioning
- Creating or editing a user always provisions their per-user database
  `userdb-<lowercase hex of username>` after the `_users` write.
- Provisioning creates the database if `couch_peruser` has not (admin `PUT`),
  installs `_design/auth` with a `validate_doc_update` guard, then sets
  `_security`: the user is always in `admins.names`; `members.names` is `[user]`
  for a private database, or empty when "Public read" / `--public-read` is set.
- "Public read" means anonymous read plus owner/admin writes; it is not a
  server-wide setting.

## Top menu
- File / Edit / View / Tools / Settings / Help. View switches modes and toggles the log panel.

## Log panel
- Header buttons: Copy, Paste, Clear log, Save log.
- Edit and File menu actions use the same log helpers.

## Window
- Default inner size is 1400 × 900.
- Window icon uses `pages/img/icon_192x192.ico` decoded to RGBA.
- Help and About dialogs show a 128×128 icon from `pages/img/icon_512x512.png`.
- Resized window size is persisted and restored by eframe.
- Connection bar uses two rows: Name/Host, then User/Pass/DB/actions.
- Left panel is labeled Connections.

## Database list flow
- Connect fetches database names only and shows them right away.
- Command pane has a Dbs section with "List Dbs" and "Dbs Info".
- "Load DB info" (database list header) and "Dbs Info" fetch details on demand.
- "Check public access" runs the per-database public check separately.
- Create Doc shows a structured key/value editor plus a "Paste full JSON" box:
  "Load JSON" parses the box into the document and clears it, "Upload file" (and
  File → "Upload JSON to editor…") loads a `.json` file into the box, "Clear"
  empties it. Save uses the current tree and, if the box is non-empty, the pasted
  JSON instead; Save is applied after the editors render so the latest edit is kept.

## Workflows
- `.github/workflows/control.yml` is the single entry point, modelled on `github/ct`.
  It runs on pushes to `main`, any tag, and manual dispatch with a `target` choice
  (`all`, `linux`, `debian`, `windows`, `macos`, `macos_intel`, `msix`, `freebsd`, `pages`).
- Every job is gated by `github.repository_owner == 'myridia'` plus the `target`
  choice; on a push all jobs run. The guard lives only in `control.yml`, so leaf
  workflows can also be dispatched directly.
- Every leaf workflow is `workflow_call` + `workflow_dispatch` only. `control.yml`
  grants `pages: write` / `id-token: write` so the `pages` target can deploy.
- `msix` needs `windows` but uses `if: always()`, so it still runs when `windows` is
  skipped; it downloads `couchy.exe` from the `veto8/couchy` `main` release.

## Conventions
- No comments in code unless asked.
- Verify: `cargo check && cargo build`
