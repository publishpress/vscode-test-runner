# Change Log

## [1.0.1] - 2024-03-21

### Changed
- Changed functionality to run tests directly in a persistent terminal instead of copying commands to clipboard
- Tests now run in the same terminal window for better workflow and visibility of test history
- Updated command titles to reflect the new functionality
- Updated VS Code engine version requirement to ^1.80.0

## [1.0.0] - 2024-03-21

### Added
- Initial release
- Added ability to copy test commands for current function (Ctrl+Alt+T / Cmd+Alt+T)
- Added ability to copy test commands for current file (Ctrl+Alt+A / Cmd+Alt+A)
- Added support for PHP test files with "Test" in their name or path
- Added automatic function name detection for test methods
