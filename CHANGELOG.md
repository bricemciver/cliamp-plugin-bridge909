# Changelog

All notable changes to this project are documented here. The format is based on
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project
follows [Semantic Versioning](https://semver.org/).

## [Unreleased]

### Changed

- Refer to the station as "KTBG - 90.9 The Bridge", the name it uses on air, in
  the plugin description and docs.

## [1.1.0] - 2026-12-05

### Added

- Show the current song as the stream title with `cliamp.player.set_stream_title`
  (cliamp v2.5.0 and later). Older cliamp versions still get the song through
  `cliamp.message`.
- Declare the `control` permission, which `set_stream_title` requires. Existing
  installs must approve the plugin again.

### Fixed

- Calling `stop_polling` from the polling timer no longer raises an error.
- Set the title again after a track change, or when playback resumes after a
  stop. cliamp clears plugin-set titles at those points.

## 1.0.0

Released before this repository tracked the plugin source.

### Added

- Poll the 90.9 The Bridge playlist API every 30 seconds while the station
  plays, and show the current song with `cliamp.message`.

[Unreleased]: https://github.com/bricemciver/cliamp-plugin-bridge909/compare/v1.1.0...HEAD
[1.1.0]: https://github.com/bricemciver/cliamp-plugin-bridge909/releases/tag/v1.1.0
