#!/bin/sh
echo "== identity"; id; umask
echo "== uid/gid maps"; cat /proc/self/uid_map /proc/self/gid_map 2>&1
echo "== ownership and modes"; stat -c '%a %u:%g %F %n' / /tmp /opt /opt/buildhome /opt/buildhome/.cache "$HOME" 2>&1
echo "== HOME=$HOME TMPDIR=${TMPDIR:-unset} SWC_NATIVE_BINDING_CACHE=${SWC_NATIVE_BINDING_CACHE:-unset}"
echo "== mounts"; grep -E ' (/|/tmp|/opt[^ ]*) ' /proc/self/mounts 2>&1
