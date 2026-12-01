# Slice Pal

Slice Pal is an Aseprite extension for keeping track of the slices in the
active sprite. It puts slice names, positions, and sizes in one scrollable
dialog, so you can find a slice and move the canvas view to it.

## Features

- Lists the active sprite's slices with their index, name, bounds, and count.
- Shows a folder prefix when one is stored in a slice's user data.
- Marks slices whose user data sets `export` to `false` with `[NO EXPORT]`.
- Provides a **View** button for each slice to center the editor on it.
- Refreshes the list on demand and reports when the active sprite has no slices.

Slice Pal reads the folder and export metadata format also used by
[Slice Utility](https://github.com/ChefMooon/slice-utility). Slice Utility
exports slices; Slice Pal displays their information and export status.
Slice Pal also accepts a plain folder path in slice user data. Missing export
status defaults to enabled. The indicator reports metadata; Slice Pal does not
perform an export.

## Installation

1. Build the extension as described below, or obtain a built extension package.
2. Open `build/slice-pal-v1.0.0.aseprite-extension` in Aseprite to install it.
   The filename reflects the name and version in `package.json`.
3. Confirm installation in Aseprite's extension dialog if prompted.

## Usage

1. Open a sprite in Aseprite and add slices using Aseprite's slice tools.
2. Choose **Sprite > Properties > Open Slice Pal**.
3. Review the count and list in the Slice Pal dialog. Each entry shows the
   slice's coordinates and dimensions in pixels.
4. Select **View** beside a slice to center the editor view on that slice.
5. Select **Refresh** after changing slices or switching sprites; the dialog
   does not automatically update. Select **Close** when finished.

The bundled `default-keys.aseprite-keys` contains no key bindings. Assign a
shortcut in Aseprite if you want one for the extension command.

## Development

Requirements: [Aseprite v1.2-beta10+](https://www.aseprite.org/), the first version with extension support, with scripting support, and Python 3. The build
script uses Python's standard library and requires no third-party packages.

From the repository root, run:

```sh
python build.py
```

The script reads the name and version from `package.json` and creates
`build/slice-pal-v1.0.0.aseprite-extension`. It packages the files directly
inside `src/` at the archive root, together with `package.json` and
`default-keys.aseprite-keys`. The generated build directory and extension
archives are ignored by Git. VS Code also provides a default **Build** task
that runs the same command.

Install the generated package in Aseprite to try changes. The repository does
not provide a separate development loader. Rebuild and reinstall as needed.
There is no automated test suite in this repository; check the dialog and its
controls in Aseprite after changes.

## Contributing

See [AGENTS.md](AGENTS.md) for repository layout, conventions, and validation
guidance. Keep changes focused and describe how they were checked.

## License

Slice Pal is available under the [MIT License](LICENSE).
