#!/bin/bash
set -e

# Ensure bin directory exists
mkdir -p bin

# Install repo if not present
if [ ! -f "bin/repo" ]; then
    echo "Installing repo tool..."
    curl https://storage.googleapis.com/git-repo-downloads/repo > bin/repo
    chmod a+x bin/repo
fi

export PATH="$PWD/bin:$PATH"

# Create aosp directory if not present
mkdir -p aosp

cd aosp

# Initialize repo if not already initialized
if [ ! -d ".repo" ]; then
    echo "Initializing AOSP repo..."
    repo init -u https://android.googlesource.com/platform/manifest --depth=1
fi

echo "AOSP repo initialized in 'aosp' directory."
echo "To sync the full source code (WARNING: >200GB), run:"
echo "  cd aosp && repo sync -c --no-tags --no-clone-bundle -j\$(nproc)"
echo ""
echo "To sync only specific projects (e.g. build), run:"
echo "  cd aosp && repo sync -c --no-tags --no-clone-bundle -j\$(nproc) platform/build"

# Verify platform/build is synced as a smoke test
echo "Syncing platform/build to verify setup..."
repo sync -c --no-tags --no-clone-bundle -j$(nproc) platform/build

echo "Setup complete."
