#!/bin/sh
# Runs on the Xcode Cloud runner, where the clone holds no node_modules, Pods or native project.
set -e
cd "$CI_PRIMARY_REPOSITORY_PATH"
brew install node cocoapods

npm ci

# Prebuild clears `ios/` when it holds no project, and these hooks live inside it.
hooks=$(mktemp -d)
cp -R ios/ci_scripts "$hooks/"

npx expo prebuild -p ios

mkdir -p ios/ci_scripts
cp -R "$hooks/ci_scripts/." ios/ci_scripts/
