#!/bin/sh
# Passes once `ls` shows up in the demo user's shell history.
grep -Eq '^ls( |$)' /home/demo/.bash_history 2>/dev/null || exit 1
