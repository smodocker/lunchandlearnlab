#!/bin/sh
# Passes once `pwd` shows up in the demo user's shell history.
# provision.sh makes bash append history after every command, so this
# is current as soon as the learner presses Enter.
grep -Eq '^pwd( |$)' /home/demo/.bash_history 2>/dev/null || exit 1
