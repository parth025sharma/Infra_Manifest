#!/bin/sh

set -e

echo "--- Starting Test Workflow ---"
echo "Repository URL: $REPO_URL"
echo "Branch: $BRANCH"
echo "Test Command: $TEST_COMMAND"
echo "------------------------------"

echo "Cloning repository..."
git clone --branch "$BRANCH" "$REPO_URL" /app/source
cd /app/source

echo "Installing dependencies..."
npm install

echo "Executing test command: '$TEST_COMMAND'..."
eval "$TEST_COMMAND"

echo "--- Test Workflow Finished Successfully ---"
