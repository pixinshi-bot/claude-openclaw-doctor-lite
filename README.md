# claude-openclaw-doctor-lite

A lightweight, **strictly read-only** bash diagnostic script (`scripts/doctor-lite.sh`) that checks your macOS/Linux environment before you waste an hour debugging **Claude Code** or **OpenClaw** setup issues.

> 中文说明：这是一个免费开源的**纯只读、离线**终端环境自检脚本（macOS / Linux，仅 38 行明文 Bash），帮你 3 秒查清 `node`、`npm`、`claude`、`openclaw` 是否就绪以及 MCP JSON 配置文件是否存在语法/尾逗号错误。**不改系统文件、不打印任何密钥、不联网。**

---

## Why This Exists

Most day-one setup headaches with Claude Code and OpenClaw come down to a handful of boring environment mismatches:

- Missing `node` / `npm` or global binaries missing from shell `PATH` (`claude` / `openclaw` not found)
- Broken MCP JSON syntax (trailing commas, invalid JSON constants, or unreadable file permissions) failing silently before a single prompt runs

`doctor-lite.sh` surfaces these core checks in one strictly offline, read-only pass so you can fix them immediately.

---

## Security & Privacy Guarantee

You should never blindly run random setup scripts from the internet. `doctor-lite.sh` is under 40 lines of plain bash so you can read every single line in under 30 seconds:

- **Strictly read-only:** Never creates, modifies, or deletes files, packages, or shell profiles.
- **Zero secret echo:** Never prints, logs, or reads API keys or environment variable values (JSON validation checks syntax only and discards stderr/contents).
- **100% offline:** Zero outbound network requests or telemetry.

---

## Quick Start

```bash
git clone https://github.com/<your-org>/claude-openclaw-doctor-lite.git
cd claude-openclaw-doctor-lite

# Inspect the script first (under 40 lines)
cat scripts/doctor-lite.sh

# Check default config (~/.claude.json)
bash scripts/doctor-lite.sh

# Or check a specific MCP / Claude JSON config file
bash scripts/doctor-lite.sh ./path/to/mcp-config.json
```

### Example Output

```text
[PASS] node found
[PASS] npm found
[WARN] claude missing. Check installation and PATH.
[WARN] openclaw missing. Check installation and PATH.
[PASS] Valid JSON
Full bilingual Starter Kit: https://pixinshi.gumroad.com/l/claude-openclaw-starter-kit
```

---

## Free Lite vs. Full Starter Kit (v1.0)

This free repo gives you the minimal offline macOS/Linux check. If you want the complete cross-platform diagnostic suite (bilingual `--lang en|zh`, `--json`, Node version & proxy env checks, Windows PowerShell `doctor.ps1`), drop-in token-saving configs, and the bilingual troubleshooting playbook, check out **Claude Code + OpenClaw Starter Kit (v1.0)**:

| Feature | Free `doctor-lite.sh` (This Repo) | Full Starter Kit v1.0 |
| --- | :---: | :---: |
| Offline read-only CLI + JSON syntax check (macOS/Linux) | Included | Included (Full `doctor.sh` + `--lang en\|zh` + `--json`) |
| Node version, PATH, env var presence & optional `--check-network` | — | Included |
| Windows PowerShell diagnostic script (`doctor.ps1`) | — | Included |
| 4 curated, schema-valid MCP starter templates | — | Included |
| Drop-in token-saving `CLAUDE.md` & `CLAUDE.zh.md` | — | Included |
| OpenClaw sanitized starter templates + 8-point safety checklist | — | Included |
| 4 daily workflow prompts (onboarding, bugfix, PR review, handoff) | — | Included |
| Bilingual 15-Minute Setup & Top 10 Real Errors Handbook | — | Included |
| Free `v1.x` minor updates | MIT Open Source | Included |

- **English / International (Gumroad — $12 Basic / $29 Pro Q&A):** `https://pixinshi.gumroad.com/l/claude-openclaw-starter-kit`
- **中文区 / 国内直达（爱发电 — ¥39 基础自助版 / ¥129 进阶答疑版）：** `https://afdian.com/a/pixinshi`

*(Note: The paid kit contains strictly original scripts, templates, and documentation—no API keys, accounts, proxy/VPN services, or remote desktop support are included.)*

---

## License

MIT License — feel free to fork, audit, and submit PRs for new read-only checks.
