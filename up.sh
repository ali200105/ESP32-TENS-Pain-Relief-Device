#!/usr/bin/env bash
git pull --rebase && git add -A && git commit -m "update" && git push
read -p "Done. Press Enter..."
