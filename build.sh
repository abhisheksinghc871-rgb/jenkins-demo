#!/bin/bash
set -e

echo '=== Jenkins Build Started ==='

echo "Build time: $(date)" > dist/build-info.txt
echo "Built by: $(whoami)" >> dist/build-info.txt
echo "Workspace: $(pwd)" >> dist/build-info.txt

echo 'Project files:' > dist/file-list.txt
ls -la >> dist/file-list.txt

echo 'Build completed successfully.'
