# Firefox Security Toolkit — Modernized Fork

A curated toolkit for **authorized web application security testing**, based on [Mazin Ahmed's Firefox Security Toolkit](https://github.com/mazen160/Firefox-Security-Toolkit).

> **Status (December 2026):** This fork provides a safe, reviewable *launcher* for Firefox add-on pages. It no longer downloads pinned legacy XPI binaries, kills running Firefox sessions, or attempts to bypass the browser's installation confirmation. Install extensions manually from the Mozilla Add-ons store after reviewing their permissions.

## Quick start

Requirements: Firefox (or Firefox ESR), Bash on Linux/macOS; a graphical browser session is needed to open add-on pages.

```bash
bash ./firefox_security_toolkit.sh list
bash ./firefox_security_toolkit.sh open core
bash ./firefox_security_toolkit.sh open all
```

`list` only prints links. `open` opens the official add-on pages in Firefox **without installing** anything. The command intentionally does not alter profiles, trust stores, browser preferences, or existing Firefox processes.

## Curated Firefox extensions

| Extension | Mozilla Add-ons | Purpose | Group |
| --- | --- | --- | --- |
| OWASP Penetration Testing Kit (PTK) | [Install page](https://addons.mozilla.org/en-US/firefox/addon/owasp-penetration-testing-kit/) | Browser-based interactive web application security testing | core |
| HackBar V2 / HackBar Free | [Install page](https://addons.mozilla.org/en-US/firefox/addon/hackbar-free/) | DevTools requests, encodings and testing helpers | core |
| HackTools | [Install page](https://addons.mozilla.org/en-US/firefox/addon/hacktools/) | Pentesting references and payload helpers | core |
| Wappalyzer | [Install page](https://addons.mozilla.org/en-US/firefox/addon/wappalyzer/) | Technology identification | core |
| FoxyProxy Standard | [Install page](https://addons.mozilla.org/en-US/firefox/addon/foxyproxy-standard/) | Route browser traffic through a testing proxy | core |
| HTTP Header Live | [Install page](https://addons.mozilla.org/en-US/firefox/addon/http-header-live/) | Inspect HTTP headers | optional |
| User-Agent Switcher and Manager | [Install page](https://addons.mozilla.org/en-US/firefox/addon/user-agent-string-switcher/) | Browser user-agent testing | optional |
| Web Developer | [Install page](https://addons.mozilla.org/en-US/firefox/addon/web-developer/) | Web development diagnostics | optional |
| Flagfox | [Install page](https://addons.mozilla.org/en-US/firefox/addon/flagfox/) | Domain/IP contextual information | optional |

An add-on's inclusion is **not** an endorsement or a security audit. Its compatibility, permissions, privacy policy, release history, and license should be checked before installation. HackBar and PTK may overlap; minimize redundant high-privilege browser extensions.

## Companion projects (not Firefox extensions)

- [OWASP ZAP](https://github.com/zaproxy/zaproxy) — intercepting proxy, manual testing and DAST automation.
- [Nikto](https://github.com/sullo/nikto) — web-server configuration and exposure scanner.
- [Hack-Free/HackBar](https://github.com/Hack-Free/HackBar) — source repository linked by HackBar V2's Mozilla listing.
- [FoxyProxy browser extension](https://github.com/foxyproxy/browser-extension) — source code linked by its Mozilla listing.

These external projects are references only; this repository does not download, install or execute them.

## Security guidance

- Use a **dedicated Firefox profile** for testing, with no personal or corporate sessions or stored credentials.
- Review extension permissions and source code where available; many DevTools and proxy add-ons can inspect sensitive browser traffic.
- Only intercept, scan, or modify applications you are authorized to test. Active scanning may change server-side state.
- Install and trust a proxy CA certificate only via an explicit, carefully scoped manual process. Never install a test CA into a global trust store by default.
- Treat add-on listing availability and project maintenance as dynamic. No auto-installation or automatic updates are performed by this script.

## Legacy implementation

The original v0.7 design and historical add-on list remain available in the repository history. See [CHANGELOG.txt](CHANGELOG.txt) for prior releases. This modernization deliberately replaces hardcoded historical download URLs instead of attempting to maintain their old binary versions.

## Attribution and license

Original author: **Mazin Ahmed** — [original repository](https://github.com/mazen160/Firefox-Security-Toolkit). Original project licensed under [MIT](LICENSE); preserve original attribution and license. Linked third-party add-ons and projects have their own licenses.

## Legal disclaimer

Use this toolkit only for lawful, explicitly authorized security assessments. You are responsible for complying with applicable laws, contracts and test scope.
