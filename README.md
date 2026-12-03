# Self-Hosted AI Ops & Auto-HTTPS Docker Templates (Dify · n8n · Postiz)

Battle-tested, copy-paste **Docker Compose + Caddy Auto-HTTPS** templates for solo founders and engineering teams tired of debugging Temporal startup races, broken n8n webhook URLs, and slow Docker registry pulls.

---

## Included Free Starter Templates

| File | What It Solves |
| :--- | :--- |
| [`n8n-caddy-https.docker-compose.yml`](n8n-caddy-https.docker-compose.yml) | Production **n8n + PostgreSQL 16 + Caddy 2 Auto-HTTPS** with `WEBHOOK_URL`, `N8N_PROTOCOL=https`, and `Asia/Shanghai` timezone pre-wired so Slack/Discord/Feishu webhooks work on the first try. |
| [`postiz-temporal-caddy.docker-compose.yml`](postiz-temporal-caddy.docker-compose.yml) + [`Caddyfile.postiz`](Caddyfile.postiz) | Self-hosted **Postiz + Temporal + PostgreSQL 17 + Redis 7.2 + Caddy Auto-HTTPS** with service healthchecks preventing Temporal boot failures. |
| [`dify-docker-mirror-fix.sh`](dify-docker-mirror-fix.sh) | One-command Linux Docker daemon mirror & log-rotation configurator fixing image-pull timeouts when deploying **Dify / RAGFlow / Open WebUI** on mainland China cloud VPSs. |
| [`vibe-code-https-deploy/`](vibe-code-https-deploy/README.md) | **AI / Vibe-Code Auto-HTTPS Deploy Kit** (`Caddyfile.template` + 5-step `deploy_check.sh` audit) for shipping **Cursor / Lovable / Bolt / Next.js / FastAPI** apps to any VPS with automatic Let's Encrypt TLS. |

---

## Want the Complete Commercial Automation & Zero-Dep MCP Bundle?

- **Global Indie Dev Kit ($29 One-Time License · v1.1)**: Adds the zero-dependency **5-tool Solana/CoinGecko MCP Server**, **HMAC-SHA256 Signed Multi-Group Webhook Relay Engine**, **AI/Vibe-Code Auto-HTTPS Deploy Suite**, and **Ollama/RAGFlow Hardware Playbooks** → **[Get the Full Production Kit](https://sealkeeper.github.io/interactive-lab-studio/overseas_kit.html)**
- **中文企业 / 个人 1v1 远程代部署与显存测算（当天交付 · 担保交易）**：在线自测硬件配置与飞书转发演示 → **[打开中文交互测算大厅](https://sealkeeper.github.io/interactive-lab-studio/ai_automation_demo.html)**

---

## Live Open-Source AI & Solana Demos
- **TailGuard AI** (Pre-Trade Solana Risk Firewall & 5-Tool MCP): https://sealkeeper.github.io/tailguard-solana-agent/
- **SolCheck** (3-Second Plain-English Token Nutrition Label): https://sealkeeper.github.io/solcheck-solana-label/
- **RugClock Atlas** (Live Solana Survival & Wash-Trading Data Journalism): https://sealkeeper.github.io/rugclock-solana-atlas/
- **GeckoSentinel** (Autonomous 30s Solana Agent & Paper Vault): https://sealkeeper.github.io/geckosentinel-solana-agent/

## License
MIT
