#!/bin/sh
set -e

mkdir -p src/__generated__

echo "==> Generating Relay types..."
npx rescript-relay-compiler

echo "==> Cleaning ReScript cache..."
npx rescript clean

echo "==> Building ReScript..."
npx rescript

echo "==> Starting watchers + dev server..."
npx rescript watch &
exec npx vite
