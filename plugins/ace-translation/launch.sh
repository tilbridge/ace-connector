#!/bin/sh
set -eu
exec "${CLAUDE_PLUGIN_ROOT:?Missing Claude plugin root}/server/ace-connector" serve
