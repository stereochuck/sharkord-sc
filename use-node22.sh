#!/usr/bin/env bash
# Switch to Node 22 from outside the workspace so nvm doesn't hit ENOWORKSPACES, then run the given command.
set -e
export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
[[ -s "$NVM_DIR/nvm.sh" ]] && . "$NVM_DIR/nvm.sh"
ORIG_PWD=$PWD
cd ~
nvm use 22
cd "$ORIG_PWD"
exec "$@"
