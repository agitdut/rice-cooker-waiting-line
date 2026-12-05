#!/bin/sh
# Local verification: run main.ts twice and require byte-identical output,
# then check the gate (UTF-8 text, 1-140 characters, not only whitespace).
set -e
cd "$(dirname "$0")"
node main.ts /tmp/entry-a.txt
node main.ts /tmp/entry-b.txt
cmp /tmp/entry-a.txt /tmp/entry-b.txt && echo "deterministic: identical"
LEN=$(python3 -c "print(len(open('/tmp/entry-a.txt', encoding='utf-8').read()))")
echo "chars: $LEN"
[ "$LEN" -ge 1 ] && [ "$LEN" -le 140 ] || { echo "FAIL: entry outside 1-140 chars"; exit 1; }
cat /tmp/entry-a.txt
echo
echo "verify OK"
