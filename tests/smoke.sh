#!/bin/sh
set -eu
./wurl --version | grep -q "wurl 0.1.0"
./wurl --help | grep -q "usage:"
test "$(./wurl 'a b&c=1')" = "a%20b%26c%3D1"
./wurl -j 'a b' | grep -q '"result":"a%20b"'
echo "wurl smoke tests passed!"
