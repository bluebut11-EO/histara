#!/bin/sh
# v15.68 올린 시각(BUILD_TIME)을 Netlify 배포 때 자동으로 (공방 12/2: 11/18 그대로였음). 실패해도 배포는 그대로.
t=$(date -u +%Y-%m-%dT%H:%M:%SZ)
sed -i "s/^const BUILD_TIME = \"[^\"]*\";/const BUILD_TIME = \"$t\";/" index.html 2>/dev/null || true
grep -q "const BUILD_TIME = \"$t\"" index.html && echo "stamp: BUILD_TIME $t" || echo "stamp: BUILD_TIME 그대로"
exit 0
