#!/bin/bash
# Standalone offline edition. Usage: doctor-lite.sh [config.json]
set +x
export -n ANTHROPIC_API_KEY OPENAI_API_KEY
unset NODE_OPTIONS NODE_COMPILE_CACHE NODE_V8_COVERAGE
config=${1:-$HOME/.claude.json}
failed=0
has() { type -P "$1" >/dev/null 2>&1; }
for tool in node npm claude openclaw; do
  if has "$tool"; then
    printf '[PASS] %s found\n' "$tool"
  elif [[ $tool = node || $tool = npm ]]; then
    printf '[FAIL] %s missing. Install Node.js LTS with npm.\n' "$tool"
    failed=1
  else
    printf '[WARN] %s missing. Check installation and PATH.\n' "$tool"
  fi
done
validate() {
  if has python3; then
    python3 -IBS -c 'import json,sys
def reject(value): raise ValueError()
json.load(sys.stdin.buffer,parse_constant=reject)'
  else
    node -e 'JSON.parse(require("fs").readFileSync(0,"utf8"))'
  fi
}
if [ ! -f "$config" ]; then
  echo '[WARN] Config not found. Pass a JSON file as the first argument.'
elif ! has python3 && ! has node; then
  echo '[WARN] Install Node.js or Python 3 to check JSON.'
elif validate 2>/dev/null < "$config"; then
  echo '[PASS] Valid JSON'
else
  echo '[FAIL] Check file permissions, JSON syntax and trailing commas.'
  failed=1
fi
echo 'Full bilingual Starter Kit: https://pixinshi.gumroad.com/l/claude-openclaw-starter-kit'
exit "$failed"
