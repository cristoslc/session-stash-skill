# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.2.0] - 2026-08-13

### Changed

- Pop is now **consumptive**: it leaves the active index (logical destruction, like `git stash drop`) but the folder is **never physically deleted** — it moves to `docs/session-stash/consumed/` with a `consumed.md` tombstone and stays readable for post-pop reference. Replaces the prior replayable-pops invariant.

## [0.1.0] - 2026-08-05

### Added

- Initial scaffold: skill definition, references, docs split, scripts, tests.
