#!/usr/bin/env bats

setup() {
  tmp="$(mktemp -d)"
  cd "$tmp"
  git init -q .
  git config user.email test@example.com
  git config user.name test
  printf 'hello\n' > tracked.txt
  git add tracked.txt
  git commit -qm initial
  git tag -m stash-base stash-base
}

teardown() {
  rm -rf "$tmp"
}

@test "patch-filter emits only files in the map" {
  printf 'modified in session\n' > tracked.txt
  printf 'other agent work\n' > other.txt
  printf 'tracked.txt\n' > map.txt

  run "$BATS_TEST_DIRNAME/../scripts/patch-filter.sh" stash-base map.txt
  [ "$status" -eq 0 ]
  [[ "$output" == *"tracked.txt"* ]]
  [[ "$output" != *"other.txt"* ]]
}

@test "patch-filter handles empty map gracefully" {
  : > map.txt
  run "$BATS_TEST_DIRNAME/../scripts/patch-filter.sh" stash-base map.txt
  [ "$status" -eq 0 ]
}

@test "patch-filter fails loudly on missing map" {
  run "$BATS_TEST_DIRNAME/../scripts/patch-filter.sh" stash-base /nonexistent-map.txt
  [ "$status" -ne 0 ]
}
