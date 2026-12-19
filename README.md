# Lean 4 + Mathlib in GitHub Codespaces

A Lean project on Lean v4.37.1 with the matching Mathlib,
set up to open in a GitHub Codespace.

## Open a codespace

On the repository's GitHub page, choose **Code → Codespaces → Create codespace on main**.

When the editor opens, a terminal shows Mathlib being unpacked.
Wait for it to print `Mathlib is ready.` before opening `Main.lean`:
a Lean file opened earlier starts compiling Mathlib from source.

## Make new codespaces start more quickly

Without a prebuild, each new codespace first spends a few minutes
installing Lean and downloading Mathlib's compiled files.
To do that part once, ahead of time, go to
**Settings → Codespaces → Set up prebuild** and choose the `main` branch.
Unpacking still happens in each new codespace.
