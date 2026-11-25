#!/bin/sh
# Gumdrop — checks anyone can run.
#
# There is no CI for this theme. That is a decision, not an omission: a theme
# that runs entirely on Hugo's own binary should be checkable with Hugo's own
# binary, and requiring a service account to verify a stylesheet is a lot of
# machinery for a folder of CSS. So these are the checks the workflow used to
# run, written to be typed.
#
# Every check here exists because something broke once. None of them are
# hypothetical, and a few of them cannot fail loudly on their own — a dropped
# `noClasses` does not break a build, it just turns every code block black.
#
#   ./scripts/check.sh
#
# Exit code is 0 when everything passed. Nothing is installed, nothing is
# uploaded, and no network is used except the Hugo binary already on PATH.

set -eu

repo=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
cd "$repo"

pass() { printf '  ok    %s\n' "$1"; }
fail() { printf '  FAIL  %s\n' "$1"; FAILED=1; }
FAILED=0

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

# --- 1. The theme builds at all ------------------------------------------------
echo "build"
if ! hugo --source exampleSite --destination "$tmp/site" --panicOnWarning --logLevel warn --quiet >"$tmp/log" 2>&1; then
  fail "exampleSite builds"
  cat "$tmp/log"
  exit 1
fi
pass "exampleSite builds, no warnings"

# --- 2. The two settings the theme cannot carry for a site ---------------------
# Hugo does not merge [markup] from theme config, so both of these live in the
# site's own file and both fail quietly when dropped. Without noClasses every
# code block is an inline-styled Monokai rectangle; without the paragraph
# setting every caption degrades to a tooltip.
echo "required config"
grep -q 'noClasses = false' exampleSite/hugo.toml \
  || fail "exampleSite keeps noClasses = false"
grep -q 'wrapStandAloneImageWithinParagraph = false' exampleSite/hugo.toml \
  || fail "exampleSite keeps wrapStandAloneImageWithinParagraph = false"
grep -q 'series = "series"' exampleSite/hugo.toml \
  || fail 'exampleSite keeps series = "series" (the demo series needs the taxonomy)'
pass "exampleSite carries the settings it needs"

# --- 3. A site that configured nothing still works ----------------------------
# This is the first thirty seconds of every install, and it is where an empty
# title bar or an empty <title> hides.
echo "bare site"
mkdir -p "$tmp/bare/themes"
hugo new site "$tmp/bare" --quiet
cp -R . "$tmp/bare/themes/gumdrop"
rm -rf "$tmp/bare/themes/gumdrop/.git"
printf 'theme = "gumdrop"\n' >> "$tmp/bare/hugo.toml"
if ! hugo --source "$tmp/bare" --destination "$tmp/bare/out" --panicOnWarning --logLevel warn --quiet >"$tmp/log" 2>&1; then cat "$tmp/log"; fi
[ "$?" -eq 0 ] || fail "bare site builds"
grep -q 'gd-notice' "$tmp/bare/out/index.html" \
  || fail "empty site says it is empty"
grep -q '<title></title>' "$tmp/bare/out/index.html" && fail "bare site has an empty <title>"
grep -q '<h1></h1>' "$tmp/bare/out/index.html" && fail "bare site has an empty <h1>"
grep -q '<a [^>]*></a>' "$tmp/bare/out/index.html" && fail "bare site has an unnamed link"
pass "bare site builds and says something"

# --- 4. Graphite --------------------------------------------------------------
echo "graphite"
mkdir -p "$tmp/gr/themes"
hugo new site "$tmp/gr" --quiet
cp -R . "$tmp/gr/themes/gumdrop"
rm -rf "$tmp/gr/themes/gumdrop/.git"
printf 'theme = "gumdrop"\n[params]\n  appearance = "graphite"\n' >> "$tmp/gr/hugo.toml"
if ! hugo --source "$tmp/gr" --destination "$tmp/gr/out" --panicOnWarning --logLevel warn --quiet >"$tmp/log" 2>&1; then cat "$tmp/log"; fi
[ "$?" -eq 0 ] || fail "graphite builds"
grep -q 'data-appearance="graphite"' "$tmp/gr/out/index.html" \
  || fail "graphite reaches the html element"
# The minifier strips the quotes from an attribute selector, so the greps for
# the selector have to be written without them or the check passes on nothing.
css=$(find "$tmp/gr/out/css" -name '*.css' | head -1)
grep -q '\[data-appearance=graphite\]' "$css" \
  || fail "graphite survives minification in the bundle"
pass "graphite builds and keeps its tokens"

# --- 5. The alert shortcode falls back instead of failing ---------------------
# Authors type level="warning" whatever the docs say. The level must fall back
# to note, must not reach the class attribute, and must not become a live region.
echo "alerts"
mkdir -p "$tmp/al/themes" "$tmp/al/content/posts"
hugo new site "$tmp/al" --quiet
cp -R . "$tmp/al/themes/gumdrop"
rm -rf "$tmp/al/themes/gumdrop/.git"
printf 'theme = "gumdrop"\n' >> "$tmp/al/hugo.toml"
cat > "$tmp/al/content/posts/a.md" <<'MD'
---
title: A
date: 2026-01-01
---

{{< alert level="note" >}}one{{< /alert >}}

{{< alert level="caution" title="Mine" >}}two{{< /alert >}}

{{< alert level="stop" >}}three{{< /alert >}}

{{< alert level="warning" >}}unknown level{{< /alert >}}
MD
if ! hugo --source "$tmp/al" --destination "$tmp/al/out" --panicOnWarning --logLevel warn --quiet >"$tmp/log" 2>&1; then cat "$tmp/log"; fi
[ "$?" -eq 0 ] || fail "alert shortcode builds"
page="$tmp/al/out/posts/a/index.html"
grep -q 'gd-alert--note' "$page" || fail "alert renders note"
grep -q 'gd-alert--caution' "$page" || fail "alert renders caution"
grep -q 'gd-alert--stop' "$page" || fail "alert renders stop"
[ "$(grep -o 'gd-alert--note' "$page" | wc -l | tr -d ' ')" -eq 2 ] \
  || fail "unknown level falls back to note"
grep -q 'gd-alert--warning' "$page" && fail "unknown level leaked into a class name"
grep -q 'role="alert"' "$page" && fail "alert became a live region"
pass "three levels, silent fallback, no live region"

# --- 6. No window inside a window --------------------------------------------
# The one rule the whole theme is organised around, and the one thing a
# screenshot cannot check. The ids are printed when it fails so the offending
# page is named rather than counted.
echo "windows"
python3 - "$tmp/site" <<'PY' || FAILED=1
import sys, pathlib
from html.parser import HTMLParser

class Nest(HTMLParser):
    def __init__(self):
        super().__init__()
        self.stack, self.bad = [], []
    def handle_starttag(self, tag, attrs):
        cls = dict(attrs).get('class') or ''
        if 'gd-window' in cls:
            if any('gd-window' in s for s in self.stack):
                self.bad.append(dict(attrs).get('id') or cls)
            self.stack.append(cls)
    def handle_endtag(self, tag):
        if tag == 'section' and self.stack:
            self.stack.pop()

root = pathlib.Path(sys.argv[1])
pages = bad_pages = 0
for f in root.rglob('*.html'):
    p = Nest(); p.feed(f.read_text(errors='replace')); pages += 1
    if p.bad:
        bad_pages += 1
        print(f'  FAIL  nested windows in {f.relative_to(root)} -> {p.bad[:3]}')
print(f'  ok    {pages} pages, no nested windows' if not bad_pages
      else f'  {bad_pages} page(s) nest windows')
sys.exit(1 if bad_pages else 0)
PY

echo
if [ "$FAILED" -ne 0 ]; then
  echo "checks failed"
  exit 1
fi
echo "all checks passed"
