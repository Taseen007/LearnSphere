#!/usr/bin/env bash
set -e
echo "LearnSphere setup script — verifying environment and building scaffold..."

command -v java >/dev/null 2>&1 || { echo "Java not found in PATH. Some steps will be skipped."; }
command -v mvn >/dev/null 2>&1 || { echo "Maven not found in PATH. Some steps will be skipped."; }
command -v node >/dev/null 2>&1 || { echo "Node not found in PATH. Some steps will be skipped."; }

if command -v mvn >/dev/null 2>&1; then
  echo "Building backend (learnsphere-platform)..."
  (cd backend/learnsphere-platform && mvn -B -DskipTests package) || echo "Maven build failed."
else
  echo "Skipping backend build. Install Maven to enable this step."
fi

if command -v npm >/dev/null 2>&1; then
  if [ -d frontend/learnsphere-web ]; then
    echo "Installing frontend dependencies..."
    (cd frontend/learnsphere-web && npm install) || echo "npm install failed."
  else
    echo "Frontend scaffold not present yet; skipping npm install."
  fi
else
  echo "Skipping frontend install. Install Node/npm to enable this step."
fi

echo "Setup script finished. See docs/SETUP_GUIDE.md for manual steps and troubleshooting."
