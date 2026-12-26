#!/usr/bin/env bash
# Firefox Security Toolkit — safe catalog launcher
# Original project by Mazin Ahmed (MIT). Modernization for manual review.
set -euo pipefail

usage() {
  cat <<'USAGE'
Firefox Security Toolkit — add-on discovery launcher

Usage:
  bash firefox_security_toolkit.sh list [core|optional|all]
  bash firefox_security_toolkit.sh open [core|optional|all]
  bash firefox_security_toolkit.sh help

'list' prints official Mozilla Add-ons pages without opening a browser.
'open' opens those pages in Firefox for manual installation (no auto-install).
No profiles, certificates, extensions, or Firefox processes are modified.
USAGE
}

# Format: group|name|official Mozilla Add-ons URL
catalog() {
  cat <<'ADDONS'
core|OWASP Penetration Testing Kit|https://addons.mozilla.org/en-US/firefox/addon/owasp-penetration-testing-kit/
core|HackBar V2 (HackBar Free)|https://addons.mozilla.org/en-US/firefox/addon/hackbar-free/
core|HackTools|https://addons.mozilla.org/en-US/firefox/addon/hacktools/
core|Wappalyzer|https://addons.mozilla.org/en-US/firefox/addon/wappalyzer/
core|FoxyProxy Standard|https://addons.mozilla.org/en-US/firefox/addon/foxyproxy-standard/
optional|HTTP Header Live|https://addons.mozilla.org/en-US/firefox/addon/http-header-live/
optional|User-Agent Switcher and Manager|https://addons.mozilla.org/en-US/firefox/addon/user-agent-string-switcher/
optional|Web Developer|https://addons.mozilla.org/en-US/firefox/addon/web-developer/
optional|Flagfox|https://addons.mozilla.org/en-US/firefox/addon/flagfox/
ADDONS
}

action="${1:-help}"
group="${2:-core}"

case "$action" in
  help|-h|--help) usage; exit 0 ;;
  list|open) ;;
  *) echo "Unknown command: $action" >&2; usage >&2; exit 2 ;;
esac

case "$group" in
  core|optional|all) ;;
  *) echo "Unknown group: $group (use core, optional or all)" >&2; exit 2 ;;
esac

if [[ "$action" == "open" ]]; then
  firefox_bin="${FIREFOXPATH:-}"
  if [[ -z "$firefox_bin" ]]; then
    firefox_bin="$(command -v firefox || true)"
  fi
  if [[ -z "$firefox_bin" && "$(uname -s)" == "Darwin" ]]; then
    firefox_bin="/Applications/Firefox.app/Contents/MacOS/firefox"
  fi
  if [[ -z "$firefox_bin" || ! -x "$firefox_bin" ]]; then
    echo "Firefox executable not found. Set FIREFOXPATH, or run 'list' instead." >&2
    exit 1
  fi
  echo "Opening official add-on pages for manual review (no installation)..."
fi

while IFS='|' read -r item_group name url; do
  if [[ "$group" != "all" && "$group" != "$item_group" ]]; then
    continue
  fi
  printf '[%s] %s — %s\n' "$item_group" "$name" "$url"
  if [[ "$action" == "open" ]]; then
    "$firefox_bin" --new-tab "$url"
  fi
done < <(catalog)
