#!/bin/bash
set -euo pipefail

current=$(pwd)
rm -rf /tmp/issueSHARK/
mkdir -p /tmp/issueSHARK/
cp -R ../issueshark /tmp/issueSHARK/
cp ../setup.py /tmp/issueSHARK/
cp ../main.py /tmp/issueSHARK/
cp ../loggerConfiguration.json /tmp/issueSHARK/
cp ../issueSHARK.def /tmp/issueSHARK/
cp * /tmp/issueSHARK/
cd /tmp/issueSHARK/

if [ -f "$current/issueSHARK_plugin.tar" ]; then
    rm "$current/issueSHARK_plugin.tar"
fi
tar -cvf "$current/issueSHARK_plugin.tar" --exclude=*.tar --exclude=build_plugin.sh --exclude=*/tests --exclude=*/__pycache__ --exclude=*.pyc *
