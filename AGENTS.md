# AGENTS.md

Guidance for AI coding agents working in this repository.

## Project

Homebrew swiftnote: Homebrew tap for SwiftNote, a menu bar notes app for Mac. brew install --cask TheShadowNinjaGMD/swiftnote/swiftnote

Licence: MIT License (see `LICENSE`).

## Layout

- `Casks/`
- `LICENSE`
- `README.md`

## Build and run

- This is a Homebrew tap. Casks live in `Casks/`. Check one with `brew style --cask <file>` and `brew audit --cask theshadowninjagmd/tap/<name>`.

## Conventions

- Keep changes small and focused, and match the existing style and file structure.
- Do not reformat or rewrite files you are not changing.
- Do not delete or overwrite existing files, the README or the licence unless asked to.
- Do not commit build output, `.DS_Store` files or secrets.
