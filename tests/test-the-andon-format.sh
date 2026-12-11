#!/usr/bin/env bash

REPOSITORY="$(cd "$(dirname "$0")/.." && pwd)"
BUILT="${ANDON_AI_PLUGIN_BUILT:-$REPOSITORY/distributions}"
RULES="$BUILT/claude/rules/andon.md"
SKILL="$BUILT/claude/skills/andon/SKILL.md"
LOADER="$BUILT/claude/hooks/load-rules.sh"

pass=0
fail=0

assert() {
  if [ "$2" = "0" ]; then
    printf "  OK  %s\n" "$1"
    pass=$((pass + 1))
  else
    printf "  KO  %s — %s\n" "$1" "$3"
    fail=$((fail + 1))
  fi
}

printed="$(printf '{}' | bash "$LOADER" 2>/dev/null)"

printf "Test group: the format reaches the session\n"

for heading in '🔴 *Problem*' '💥 *Impact*' '❓ *Question*' '🔧 *What we tried*'; do
  printf '%s' "$printed" | grep --quiet --fixed-strings -e "$heading"
  assert "the session is given $heading" "$?" "it is not in what the loader printed"
done

printf '%s' "$printed" | grep --quiet --fixed-strings -e '[Andon]['
assert "the session is given the label line" "$?" "no [Andon][ in what the loader printed"

printf "\nTest group: the skill and the rules agree\n"

for heading in '🔴 *Problem*' '💥 *Impact*' '❓ *Question*' '🔧 *What we tried*'; do
  grep --quiet --fixed-strings -e "$heading" "$RULES"
  assert "the rules carry $heading" "$?" "it is not in the rules"
done

grep --quiet --fixed-strings -e 'rules/andon.md' "$SKILL"
assert "the skill names the rules rather than restating the format" "$?" \
  "the skill does not point at the rules"

printf '%s' "$(grep -c '^\[Andon\]\[' "$SKILL")" | grep --quiet '^0$'
assert "the skill writes no second copy of the format" "$?" \
  "the skill holds the format as well as the rules"

printf "\nTest group: it knows no workplace\n"

grep --quiet --ignore-case --extended-regexp '\b(slack|ticket|board|cockpit|jira)\b' "$RULES" "$SKILL"
[ "$?" = "1" ]
assert "neither file names a channel or a board" "$?" "one of them does"

printf "\n%d passed, %d failed\n" "$pass" "$fail"
[ "$fail" -eq 0 ]
