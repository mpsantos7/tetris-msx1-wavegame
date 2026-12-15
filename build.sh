#!/bin/bash
if type -P node >/dev/null; then
	node ../../engine/script/js/build.js "$@"
else
	../../tools/build/Node/node ../../engine/script/js/build.js "$@"
fi
