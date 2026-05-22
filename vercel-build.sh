#!/bin/bash
# Vercel build script for full-stack Node.js app

# Install dependencies
pnpm install --frozen-lockfile

# Build the application
pnpm build

# Verify dist/index.js exists
if [ ! -f dist/index.js ]; then
  echo "Error: dist/index.js not found after build"
  exit 1
fi

echo "Build completed successfully"
echo "Server entry point: dist/index.js"
echo "Static files: dist/public"
