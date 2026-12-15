# homebrew-tap

Homebrew formulae for my tools.

```sh
brew tap andples/tap
brew trust andples/tap   # Homebrew 6+ refuses untrusted taps without this
brew install peek        # or uview, ctui, ttyp
```

| Formula | What it is |
|---|---|
| [peek](https://github.com/andples/peek) | A minimal macOS Markdown viewer. Builds from source; add `--with-diagrams` for Mermaid diagrams. |
| [uview](https://github.com/andples/uview) | A minimal macOS image viewer. Builds from source. |
| [ctui](https://github.com/andples/ctui) | A minimal terminal calendar and task list. |
| [ttyp](https://github.com/andples/tui-type) | A terminal typing test. |

ctui and ttyp used to have their own taps (`andples/ctui` and `andples/ttyp`). Those still work
and point here.
