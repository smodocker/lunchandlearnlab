#!/bin/sh
# Passes once `start-demo` shows up in the demo user's shell history.
grep -Eq '^start-demo( |$)' /home/demo/.bash_history 2>/dev/null || exit 1
