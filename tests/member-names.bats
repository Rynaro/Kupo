#!/usr/bin/env bats
# The installed receiver is a prompt. Exercise its shipped constraints and templates.

setup() {
  cd "$BATS_TEST_DIRNAME/.."
}

@test "parent aliases preserve the sender set and wire version" {
  jq -e '.properties.schema_version.const == "1" and
    (.properties.task_ref.properties.from_eidolon.enum | sort) ==
    (["spectra","vigil","nashu","forge","ignis","apivr","atlas","locke","orchestrator","human"] | sort)' schemas/kupo-edit-proposal.v2.json
  for sender in locke ignis nashu; do
    grep -Fx "from: $sender" "contracts/$sender-to-kupo.yaml"
    grep -Fx '  - DELEGATE' "contracts/$sender-to-kupo.yaml"
    grep -Fx "to: $sender" "contracts/kupo-to-$sender.yaml"
  done
}
