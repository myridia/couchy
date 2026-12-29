# Agents7.md: couchy

Our notes. Project facts are in `AGENTS.md`.

## Task menu
`./ask.sh` builds its menu from the `# id:` / `# section:` / `# desc:` headers in
`ask.d/*.sh`; a new task is only a new file there. Each section owns a block of ten
ids: RUN 1, BUILD 11, SETUP 21, CLEANUP 31. `ask.d/lib.sh` (root folder, system,
cargo path) is sourced by every task and not listed.

## Old scripts
`run.sh` and `clean.sh` delete entries from the live `logger` database as soon as
they start. They are not in the menu. Start the app with `./ask.sh`, task 1.

## Window layout
Newer than the "Modes", "Top menu" and "Database list flow" parts of `AGENTS.md`
and the GUI labels in `vocabulary.md`.
- Menus: File, Servers, View, Help. **Servers** adds and manages servers, connects
  to a saved one and disconnects.
- Left: Servers, Databases, Users, Settings. There is no command panel on the right;
  each page has its own buttons on top, and deleting is under "Clean up".
- The server form and the open connection are separate: `session` holds the
  connection in use, so editing another server does not change it.
- Results and errors show in a bar under the menu (`notice_for`). The activity log
  is hidden until it is opened at the bottom right.
- Documents load 500 at a time (`list_docs_page`); the search asks the server for
  IDs that start with the text.
- "Delete all documents" asks for the database name.
