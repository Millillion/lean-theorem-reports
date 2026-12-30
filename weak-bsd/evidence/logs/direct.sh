#!/bin/bash
# ./direct.sh paranoid|lean4lean EXPORT.ndjson NAME : runs one checker on one export in the sandbox comparator uses, without comparator's own 13 GB alongside.
# The checker's exit code goes to NAME.exit; 0 means it accepted every declaration in the export.
cd "$(dirname "$0")"; T=$HOME/.elan/toolchains/leanprover--lean4---v4.37.1; F=$(realpath "$2"); L=$(realpath ../exports/lean4lean/.lake/build/bin/lean4lean)
case $1 in paranoid) B=$T/bin/leanchecker-paranoid; A="--silent --from-export";; lean4lean) B=$L; A="--import";; *) exit 99;; esac
rm -f "$3.exit"; date > "$3.start"
/usr/bin/time -v bwrap --ro-bind / / --tmpfs /home --tmpfs /root --tmpfs /run/user --tmpfs /tmp --dir /tmp/home --dev /dev --proc /proc --clearenv --tmpfs /run --tmpfs /var \
  --ro-bind "$F" "$F" --ro-bind "$T" "$T" --ro-bind "$B" "$B" --setenv LEAN_ABORT_ON_PANIC 1 --setenv HOME /tmp/home --unshare-all --die-with-parent --new-session --chdir /tmp \
  -- "$B" $A "$F" > "$3.log" 2>&1
c=$?; echo "exit code $c at $(date)" | tee "$3.exit"; exit $c
