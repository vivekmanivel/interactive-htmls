#!/usr/bin/env bash
# Pre-publish safety checks for every tool. Exit non-zero on any failure.
set -uo pipefail
cd "$(dirname "$0")/.."
fail=0
err(){ echo "FAIL [$1] $2"; fail=1; }
for d in tools/*/; do
  t=${d%/}; h="$t/index.html"; n=$(basename "$t")
  for f in index.html README.md CHANGELOG.md tool.json; do [ -f "$t/$f" ] || err "$n" "missing $f"; done
  [ -f "$h" ] || continue
  grep -qiE 'data sources|sources &amp; disclaimer|sources and credits' "$h" || err "$n" "no data sources / credits section"
  grep -qiE 'not (financial|legal|professional|medical|dietetic|tax)|not advice|is for general information' "$h" || err "$n" "no disclaimer"
  grep -qiE 'googletagmanager|google-analytics|gtag\(|plausible.io|matomo|hotjar|segment\.com|clarity\.ms|facebook\.net|mixpanel|posthog|sentry\.io|sentry-cdn' "$h" && err "$n" "analytics/tracker found"
  grep -qiE 'sendBeacon' "$h" && err "$n" "sendBeacon (data transfer) found"
  grep -qiE '<form[^>]*action=["'"'"']?https?:' "$h" && err "$n" "form posts to external URL"
  # case-sensitive, and embedded fonts/images (base64) are skipped: random letters there are not keys
  sed -E 's#base64,[A-Za-z0-9+/=]+#base64,#g' "$h" | grep -qE '(sk|pk)_live_|AKIA[0-9A-Z]{16}|-----BEGIN [A-Z ]*PRIVATE KEY' && err "$n" "possible secret"
  grep -qiE '<script[^>]+src=["'"'"']?https?:' "$h" && err "$n" "external script (must be inlined)"
  # Private-only personal/company blocklist, checked on the four published files (reference/ folders stay private)
  if [ -f .forbidden-patterns ]; then
    while IFS= read -r p; do [ -z "$p" ] || [[ "$p" == \#* ]] && continue
      grep -qiE "$p" "$t"/index.html "$t"/README.md "$t"/CHANGELOG.md "$t"/tool.json && err "$n" "forbidden pattern: $p"; done < .forbidden-patterns
  fi
done
[ $fail -eq 0 ] && echo "All checks passed." || exit 1
