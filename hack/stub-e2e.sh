#!/bin/sh
set -eu
echo "event=${GITHUB_EVENT_NAME} attempt=${GITHUB_RUN_ATTEMPT} ref=${GITHUB_REF}"
sleep "$(cat .sandbox/sleep 2>/dev/null || echo 20)"
if [ "$GITHUB_EVENT_NAME" = pull_request ] && [ -f .sandbox/fail-on-pr ]; then
  echo "stub: failing on the pull request as asked"; exit 1
fi
if [ "$GITHUB_EVENT_NAME" = merge_group ]; then
  if [ -f .sandbox/fail-always ]; then echo "stub: failing every attempt"; exit 1; fi
  if [ -f .sandbox/fail-first-attempt ] && [ "$GITHUB_RUN_ATTEMPT" = 1 ]; then
    echo "stub: failing the first attempt"; exit 1
  fi
fi
echo "stub: passed"
