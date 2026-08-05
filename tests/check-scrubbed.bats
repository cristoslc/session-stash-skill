#!/usr/bin/env bats

@test "check-scrubbed passes a clean router file" {
  cat > "$BATS_TEST_TMPDIR/good.md" <<'EOF'
# Stash router
Context window routing: see disclosure tiers.
Encryption key: retrieve per settings.yaml.
Next action: resume from transcript.
EOF
  run "$BATS_TEST_DIRNAME/../scripts/check-scrubbed.sh" "$BATS_TEST_TMPDIR/good.md"
  [ "$status" -eq 0 ]
}

@test "check-scrubbed fails on an embedded secret" {
  cat > "$BATS_TEST_TMPDIR/bad.md" <<'EOF'
# Stash router
Context window routing: see disclosure tiers.
Key: ghp_abcdefghijklmnopqrstuvwxyz1234567890
EOF
  run "$BATS_TEST_DIRNAME/../scripts/check-scrubbed.sh" "$BATS_TEST_TMPDIR/bad.md"
  [ "$status" -ne 0 ]
}

@test "check-scrubbed fails on a missing key reference" {
  cat > "$BATS_TEST_TMPDIR/nokey.md" <<'EOF'
# Stash router
Context window routing: see disclosure tiers.
EOF
  run "$BATS_TEST_DIRNAME/../scripts/check-scrubbed.sh" "$BATS_TEST_TMPDIR/nokey.md"
  [ "$status" -ne 0 ]
}

@test "check-scrubbed fails loudly on missing file" {
  run "$BATS_TEST_DIRNAME/../scripts/check-scrubbed.sh" /nonexistent
  [ "$status" -ne 0 ]
}
