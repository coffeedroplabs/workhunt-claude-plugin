#!/usr/bin/env bash
# Runs the eval suite against the plugin. Run from the repository root; extra
# arguments go to `claude plugin eval` (for example --case start-new-user --runs 1).
#
# The cases live in evals/ at the repository root, outside the plugin folder the
# Claude plugin directory scans: its policy refuses files with web addresses or
# commands, and the tool mocks are full of them. `claude plugin eval` only reads
# cases below the plugin, so this copies them in for the run (the copy is
# gitignored) and removes the copied cases afterwards.
set -euo pipefail

plugin=plugins/workhunt
rm -rf "$plugin/evals"
cp -R evals "$plugin/evals"
# Keep results/ (where eval writes its report by default); drop the copied cases.
trap 'find "$plugin/evals" -mindepth 1 -maxdepth 1 ! -name results -exec rm -rf {} +' EXIT
claude plugin eval "$plugin" "$@"
