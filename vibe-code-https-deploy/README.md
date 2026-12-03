# Vibe-Code & AI Web App Auto-HTTPS Deployment Starter (Caddy 2 + Pre-Flight Audit)

Deploy any AI-generated web app (**Cursor, Lovable, Bolt, v0, Next.js, Vite, React, Vue, FastAPI, Flask, Node.js**) to your own VPS with **zero-maintenance Let's Encrypt HTTPS**, `www -> apex` redirect, WebSocket support, and security headers in under 5 minutes.

## Quick Start

1. Point your domain's `@` and `www` DNS `A` records to your Linux VPS public IPv4.
2. Copy [`Caddyfile.template`](Caddyfile.template) to `/etc/caddy/Caddyfile`, replace `yourdomain.com` and local port `3000`.
3. Validate and reload Caddy:
   ```bash
   caddy validate --config /etc/caddy/Caddyfile
   sudo systemctl reload caddy
   ```
4. Verify DNS, local service health, HTTP→HTTPS 301 redirect, TTFB, and TLS certificate expiry in one command:
   ```bash
   chmod +x deploy_check.sh
   ./deploy_check.sh yourdomain.com 3000
   ```
