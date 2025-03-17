# Installation Guide for Test Runner Extension

## Quick Installation

Run the provided installation script:

```bash
./install.sh
```

This will automatically install the extension to your VS Code extensions directory and set up all necessary dependencies.

## Manual Installation

If the installation script doesn't work for your environment, follow these steps:

1. Copy this entire directory to your VS Code extensions directory:
   - Windows: `%USERPROFILE%\.vscode\extensions\publishpress.test-runner-1.0.0`
   - macOS: `~/.vscode/extensions/publishpress.test-runner-1.0.0`
   - Linux: `~/.vscode/extensions/publishpress.test-runner-1.0.0`

2. Navigate to the extension directory and install dependencies:
   ```bash
   cd <extension_directory>
   npm install --production
   ```

3. Restart VS Code

## Usage

### Running a Single Test Function

1. Open a test file
2. Place your cursor inside a test function
3. Press `Cmd+Alt+T` (Mac) or `Ctrl+Alt+T` (Windows/Linux)
4. A terminal will open and run the command `c test <path>:<function>`

### Running All Tests in Current File

1. Open a test file
2. Press `Cmd+Alt+A` (Mac) or `Ctrl+Alt+A` (Windows/Linux)
3. A terminal will open and run the command `c test <path>` to run all tests in the current file

## Troubleshooting

If the extension doesn't work after installation:

1. Check the VS Code Developer Tools (Help > Toggle Developer Tools) for any error messages
2. Make sure the extension is enabled in VS Code (Extensions view)
3. Try reloading the VS Code window (Developer: Reload Window command)
4. Verify that the test file contains "Test" in its name or path
5. Ensure your cursor is positioned inside a test function when running a single test
