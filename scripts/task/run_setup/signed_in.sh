#!/bin/sh
# start-demo writes this marker only after `sbx login` succeeds, i.e. after
# the learner has confirmed the sign-in in the browser.
[ -f /home/demo/.sbx-signed-in ] || exit 1
