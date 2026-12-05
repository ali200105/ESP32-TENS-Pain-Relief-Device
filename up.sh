#!/usr/bin/env bash
git add -A
git commit -m "update" || true
git pull --rebase && git push
read -p "Done. Press Enter..."
