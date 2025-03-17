#!/bin/bash

# Ask user which IDE they want to install the extension for
echo "Which IDE would you like to install this extension for?"
echo "1) VS Code"
echo "2) Cursor"
read -p "Enter your choice (1 or 2): " IDE_CHOICE

if [ "$IDE_CHOICE" != "1" ] && [ "$IDE_CHOICE" != "2" ]; then
    echo "Invalid choice. Defaulting to VS Code."
    IDE_CHOICE="1"
fi

# Set IDE name for display purposes
if [ "$IDE_CHOICE" = "1" ]; then
    IDE_NAME="VS Code"
    IDE_DIR=".vscode"
else
    IDE_NAME="Cursor"
    IDE_DIR=".cursor"
fi

echo "Installing extension for $IDE_NAME..."

# Get the OS type
OS=$(uname -s)

# Define the VS Code extensions directory based on OS
if [ "$OS" = "Darwin" ]; then
    # macOS
    EXTENSION_DIR="$HOME/$IDE_DIR/extensions"
elif [ "$OS" = "Linux" ]; then
    # Linux
    EXTENSION_DIR="$HOME/$IDE_DIR/extensions"
else
    # Windows (Git Bash or similar)
    EXTENSION_DIR="$USERPROFILE/$IDE_DIR/extensions"
fi

# Create extension directory if it doesn't exist
mkdir -p "$EXTENSION_DIR"

# Get the current directory
CURRENT_DIR=$(pwd)

# Create a unique extension directory name
EXTENSION_NAME="publishpress.test-runner-1.0.1"
TARGET_DIR="$EXTENSION_DIR/$EXTENSION_NAME"

# Remove existing extension if it exists
if [ -d "$TARGET_DIR" ]; then
    echo "Removing existing extension..."
    rm -rf "$TARGET_DIR"
fi

# Create the target directory
mkdir -p "$TARGET_DIR"

# Copy all necessary files
echo "Copying extension files..."
cp -r "$CURRENT_DIR"/* "$TARGET_DIR"

# Remove unnecessary files from the target directory
echo "Cleaning up..."
rm -rf "$TARGET_DIR/node_modules"
rm -f "$TARGET_DIR/install.sh"

# Install dependencies
echo "Installing dependencies..."
cd "$TARGET_DIR" && npm install --production

echo "Extension installed successfully!"
echo "Restart VS Code to activate the extension."
