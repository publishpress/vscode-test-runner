# Contributing to Test Runner Extension

Thank you for your interest in contributing to the Test Runner extension! This document provides guidelines and instructions for contributing to this project.

## Development Setup

1. Clone the repository
2. Navigate to the extension directory
3. Install dependencies:
   ```bash
   npm install
   ```
4. Open the project in VS Code
5. Press F5 to start debugging (this will open a new VS Code window with the extension loaded)

## Project Structure

- `extension.js`: Main extension code
- `package.json`: Extension manifest
- `.vscode/`: VS Code configuration files
- `images/`: Extension icons and images
- `test-sample.php`: Sample test file for testing the extension

## Coding Guidelines

- Follow JavaScript best practices
- Use ES6 features where appropriate
- Document your code with JSDoc comments
- Keep the code simple and maintainable

## Testing

Before submitting a pull request, please test your changes:

1. Make sure the extension activates correctly
2. Test the extension with different types of test files
3. Verify that the extension correctly identifies test functions
4. Check that the terminal command is correctly formatted

## Submitting Changes

1. Create a new branch for your changes
2. Make your changes
3. Test your changes
4. Submit a pull request with a clear description of the changes

## Building the Extension

To build the extension for distribution:

1. Update the version number in `package.json`
2. Run the following command:
   ```bash
   npm run vscode:prepublish
   ```

## License

By contributing to this project, you agree that your contributions will be licensed under the same license as the project.
