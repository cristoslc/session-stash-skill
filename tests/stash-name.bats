#!/usr/bin/env bats

@test "stash-name produces YYYY-MM-DD_HH-MM-slug format" {
  run "$BATS_TEST_DIRNAME/../scripts/stash-name.sh" "Debug Backup Pipeline"
  [ "$status" -eq 0 ]
  [[ "$output" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}_[0-9]{2}-[0-9]{2}-debug-backup-pipeline$ ]]
}

@test "stash-name requires a slug argument" {
  run "$BATS_TEST_DIRNAME/../scripts/stash-name.sh"
  [ "$status" -ne 0 ]
}

@test "stash-name slug cleanup lowercases and strips punctuation" {
  run "$BATS_TEST_DIRNAME/../scripts/stash-name.sh" "  Weird!! Slug--With_underscores  "
  [[ "$output" =~ -weird-slug-with-underscores$ ]]
}
