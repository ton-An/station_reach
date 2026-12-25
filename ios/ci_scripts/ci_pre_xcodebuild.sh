#!/bin/sh
# Runs before xcodebuild. The generated project holds one build number, and TestFlight refuses a
# number it has seen, so each build stamps Xcode Cloud's own.
set -e

if [ "$CI_XCODEBUILD_ACTION" != "archive" ]; then
    exit 0
fi

cd "$CI_PRIMARY_REPOSITORY_PATH/ios"
agvtool new-version -all "$CI_BUILD_NUMBER"
