# Repository Guide

## Project summary

Slice Pal is an Aseprite extension that displays information about slices in
an active sprite. Its dialog lists slice bounds, folder metadata, and export
status, and can move the editor view to a slice. It does not export slices.

## Layout

- `src/init.lua` registers the extension command with Aseprite.
- `src/slice_pal.lua` builds and refreshes the Slice Pal dialog.
- `src/util.lua` parses slice user data for folder and export information.
- `package.json` declares extension metadata and contributed scripts and keys.
- `default-keys.aseprite-keys` is the contributed key configuration; it
  currently defines no bindings.
- `build.py` packages the extension using Python's standard library.
- `.vscode/tasks.json` defines a default build task that runs the script.
- `build/` holds generated packages and is ignored by Git.

## Build and validation

Run from the repository root:

```sh
python build.py
```

The script reads the package name and version, then writes
`build/<name>-v<version>.aseprite-extension`. It packages the direct contents
of `src/` at the archive root, plus `package.json` and the key configuration.
The VS Code **Build** task runs the same command.

No automated tests are present. For changes to extension behavior, install the
built package in Aseprite and manually check the affected behavior. Useful
checks include an active sprite with slices, a sprite with none, refresh after
changes or switching sprites, the View buttons, folder metadata, and the
`[NO EXPORT]` indicator. Report checks that could not be performed.

## Lua conventions

- Follow the surrounding Lua style and keep changes focused.
- Modules use `require` and return a table of functions where applicable.
- The entry point registers a command with `plugin:newCommand` and an
  `onclick` callback. Dialog controls also use callbacks.
- Use local variables where appropriate and preserve the existing naming style
  in the code being changed; the project currently mixes naming styles.
- Slice user data can be absent, a plain folder string, or a table-like string.
  Preserve the default enabled export status when that field is absent.
- The parser is shared in intent with Slice Utility; consider compatibility
  with its data format when changing parsing behavior.

## Aseprite API constraints

- The command is registered in the `sprite_properties` group.
- `app.activeSprite` can be absent; check it before reading its slices.
- The dialog is nonmodal and is rebuilt when refreshed. It does not subscribe
  to sprite changes, so its contents can become stale until refreshed.
- Slice navigation uses `app.editor.scroll` and the slice bounds. Validate
  changes to editor interaction inside Aseprite.
- Dialog placement uses `app.window` dimensions and `Rectangle`.
- The parser evaluates table-like user data with Lua `load` and `pcall`;
  preserve compatibility and assess the implications before changing it.

## Safety and scope

- Do not commit generated build output or extension archives: `.gitignore`
  excludes `build/`, `*.zip`, and `*.aseprite-extension`.
- Do not assume a release exists or that a generated archive has been tested.
- Keep packaging paths consistent with the script and `package.json`.

## Documentation index

- [README.md](README.md): features, installation, usage, and development.
- [LICENSE](LICENSE): MIT license terms.
