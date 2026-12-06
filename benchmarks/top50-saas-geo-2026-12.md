# Top 50 B2B SaaS AI Search Readiness (GEO) Benchmark — December 2026

- **Audit Date**: `2026-12-03` (UTC `2026-12-02T23:11Z`)
- **Dataset CSV**: [`top50-saas-geo-2026-12.csv`](./top50-saas-geo-2026-12.csv)
- **Methodology**: Deterministic pure-HTTP audit (no headless browser) scoring 4 weighted signals out of 100:
  1. **AI Crawler Policy (30 pts)**: RFC 9309 `robots.txt` + `<meta name="robots">` + `X-Robots-Tag` across 8 bots (`GPTBot`, `OAI-SearchBot`, `ChatGPT-User`, `ClaudeBot`, `PerplexityBot`, `Google-Extended`, `Applebot-Extended`, `CCBot`)
  2. **`llms.txt` & Agent Discovery (25 pts)**: `/llms.txt` presence, SPA HTML soft-404 rejection, `llmstxt.org` Markdown validation, `/llms-full.txt`, and `/.well-known/mcp.json`
  3. **Structured Data & Metadata (25 pts)**: Homepage JSON-LD (`@type` / `@graph`), canonical link, Open Graph tags, meta description, and `sitemap.xml`
  4. **SSR Text Readability (20 pts)**: Non-JS visible server-rendered text extraction and empty SPA shell detection
- **Tool Used**: [`signalforge_mcp/ai-search-geo-auditor-mcp`](https://apify.com/signalforge_mcp/ai-search-geo-auditor-mcp) (Build `0.1.3`, 512 MB Batch, `concurrency: 5`, `timeoutMs: 12000`, `~11s` total wall time)
- **Sample**: 50 major B2B SaaS, AI, DevTools, and GTM websites (**47 audited `ok`**, **3 WAF-challenged `error_retryable`** at `$0` charge: `perplexity.ai`, `gusto.com`, `snowflake.com`)

---

## Executive Findings (47 Reachable Public Sites)

- **Overall Score Distribution**: Average **83.1 / 100**, Median **90 / 100**, Range **55–96**.
- **Top 3 Leaders (96 / A)**: `cal.com`, `cloudflare.com`, and `zapier.com`.
- **The Biggest Irony**: **`openai.com` (55 / C)**, **`anthropic.com` (55 / C)**, and **`huggingface.co` (57 / C)** sit at the bottom of the 50-SaaS leaderboard — none of the three publishes `/llms.txt` or homepage JSON-LD.
- **`llms.txt` Adoption**:
  - **38 / 47 (80.9%)** publish `/llms.txt`, and **36 / 47 (76.6%)** pass `llmstxt.org` Markdown structure validation (H1 + links/sections).
  - **2 / 47 (`salesforce.com`, `twilio.com`)** serve massive link dumps (~2,000 links each) that fail `llmstxt.org` Markdown validation (missing H1 structure).
  - **9 / 47 (19.1%)** have no `/llms.txt` at all (`openai.com`, `anthropic.com`, `huggingface.co`, `docker.com`, `clay.com`, `figma.com`, `miro.com`, `airtable.com`, `paddle.com`).
  - **11 / 47 (23.4%)** publish `/llms-full.txt` (`cloudflare.com`, `supabase.com`, `github.com`, `postman.com`, `zapier.com`, `atlassian.com`, `clickup.com`, `shopify.com`, `brex.com`, `deel.com`, `cal.com`).
- **AI Crawler Policies (`robots.txt` + Meta + `X-Robots-Tag`)**:
  - **0 / 47** block AI Search / Browsing bots (`OAI-SearchBot`, `ChatGPT-User`, `PerplexityBot`).
  - Only **1 / 47 (`figma.com`)** selectively blocks AI training bots (`GPTBot`, `ClaudeBot`, `Google-Extended`, `CCBot`) while leaving search bots unblocked.
  - **8–10 / 47** explicitly list `Allow: /` rules for AI bots in `robots.txt`; the rest remain open by default (`unspecified`).
- **Structured Data & Agent Discovery Gaps**:
  - **11 / 47 (23.4%)** ship **zero homepage JSON-LD** — including `github.com`, `shopify.com`, `linear.app`, `slack.com`, `deel.com`, `openai.com`, `anthropic.com`, `huggingface.co`, `miro.com`, `airtable.com`, and `paddle.com`.
  - Only **6 / 47 (12.8%)** publish `/.well-known/mcp.json` (`cloudflare.com`, `postman.com`, `sentry.io`, `notion.so`, `monday.com`, `twilio.com`).
  - Only **1 / 47 (`slack.com`)** still exposes the legacy `/.well-known/ai-plugin.json`.
  - **0 / 47** had JS-only empty SPA shells (`jsShellSuspected: false`) or `llms.txt` HTML soft-404 traps among these 47 enterprise homepages (soft-404s and empty SPA shells appear much more frequently in SMB/mid-market SaaS).

---

## Complete Ranked Leaderboard (47 `ok` Domains)

Sub-scores format: `Crawler(30) / llms.txt(25) / Schema(25) / SSR(20)`.

| # | Domain | Score | Grade | Sub-Scores | `llms.txt` | Valid MD | `llms-full` | Links | `mcp.json` | JSON-LD Types | Latency |
|---:|---|---:|:---:|---|:---:|:---:|:---:|---:|:---:|---:|---:|
| 1 | `cal.com` | **96** | A | 30/23/25/18 | Yes | Yes | Yes | 53 | No | 3 | 636 ms |
| 2 | `cloudflare.com` | **96** | A | 30/25/25/16 | Yes | Yes | Yes | 90 | Yes | 3 | 435 ms |
| 3 | `zapier.com` | **96** | A | 30/23/25/18 | Yes | Yes | Yes | 96 | No | 5 | 351 ms |
| 4 | `atlassian.com` | **94** | A | 30/23/25/16 | Yes | Yes | Yes | 101 | No | 4 | 937 ms |
| 5 | `monday.com` | **94** | A | 30/21/25/18 | Yes | Yes | No | 53 | Yes | 4 | 713 ms |
| 6 | `supabase.com` | **94** | A | 30/23/25/16 | Yes | Yes | Yes | 689 | No | 4 | 498 ms |
| 7 | `brex.com` | **92** | A | 30/23/21/18 | Yes | Yes | Yes | 1,202 | No | 1 | 408 ms |
| 8 | `gitlab.com` | **92** | A | 30/19/25/18 | Yes | Yes | No | 56 | No | 4 | 302 ms |
| 9 | `hubspot.com` | **92** | A | 30/19/25/18 | Yes | Yes | No | 224 | No | 4 | 3,627 ms |
| 10 | `netlify.com` | **92** | A | 30/19/25/18 | Yes | Yes | No | 27 | No | 5 | 329 ms |
| 11 | `notion.so` | **92** | A | 30/21/25/16 | Yes | Yes | No | 45 | Yes | 3 | 455 ms |
| 12 | `postman.com` | **92** | A | 30/25/21/16 | Yes | Yes | Yes | 91 | Yes | 2 | 659 ms |
| 13 | `stripe.com` | **92** | A | 30/19/25/18 | Yes | Yes | No | 306 | No | 2 | 516 ms |
| 14 | `zendesk.com` | **92** | A | 30/19/25/18 | Yes | Yes | No | 2,056 | No | 5 | 521 ms |
| 15 | `datadoghq.com` | **91** | A | 30/19/24/18 | Yes | Yes | No | 2,116 | No | 4 | 448 ms |
| 16 | `webflow.com` | **91** | A | 30/19/24/18 | Yes | Yes | No | 75 | No | 4 | 286 ms |
| 17 | `apollo.io` | **90** | A | 30/19/25/16 | Yes | Yes | No | 206 | No | 2 | 807 ms |
| 18 | `asana.com` | **90** | A | 30/19/25/16 | Yes | Yes | No | 149 | No | 3 | 537 ms |
| 19 | `gong.io` | **90** | A | 30/19/25/16 | Yes | Yes | No | 107 | No | 4 | 743 ms |
| 20 | `intercom.com` | **90** | A | 30/19/25/16 | Yes | Yes | No | 53 | No | 7 | 704 ms |
| 21 | `make.com` | **90** | A | 30/19/25/16 | Yes | Yes | No | 70 | No | 3 | 865 ms |
| 22 | `mistral.ai` | **90** | A | 30/19/25/16 | Yes | Yes | No | 61 | No | 2 | 658 ms |
| 23 | `plaid.com` | **90** | A | 30/19/25/16 | Yes | Yes | No | 1,469 | No | 2 | 304 ms |
| 24 | `rippling.com` | **90** | A | 30/19/25/16 | Yes | Yes | No | 62 | No | 3 | 445 ms |
| 25 | `sentry.io` | **90** | A | 30/21/21/18 | Yes | Yes | No | 493 | Yes | 2 | 705 ms |
| 26 | `vercel.com` | **90** | A | 30/19/25/16 | Yes | Yes | No | 112 | No | 3 | 368 ms |
| 27 | `clickup.com` | **89** | A | 30/23/18/18 | Yes | Yes | Yes | 50 | No | 1 | 492 ms |
| 28 | `okta.com` | **88** | A | 30/19/21/18 | Yes | Yes | No | 1,569 | No | 1 | 1,833 ms |
| 29 | `twilio.com` | **88** | A | 30/15/25/18 | Yes | **No** | No | 2,087 | Yes | 2 | 316 ms |
| 30 | `mongodb.com` | **86** | A | 30/19/21/16 | Yes | Yes | No | 64 | No | 1 | 933 ms |
| 31 | `ramp.com` | **86** | A | 30/19/21/16 | Yes | Yes | No | 70 | No | 1 | 891 ms |
| 32 | `n8n.io` | **84** | B | 30/17/21/16 | Yes | Yes | No | 4 | No | 1 | 723 ms |
| 33 | `salesforce.com` | **82** | B | 30/13/21/18 | Yes | **No** | No | 1,982 | No | 1 | 2,579 ms |
| 34 | `deel.com` | **78** | B | 30/23/9/16 | Yes | Yes | Yes | 55 | No | 0 | 1,263 ms |
| 35 | `github.com` | **78** | B | 30/23/9/16 | Yes | Yes | Yes | 117 | No | 0 | 354 ms |
| 36 | `shopify.com` | **78** | B | 30/23/9/16 | Yes | Yes | Yes | 74 | No | 0 | 473 ms |
| 37 | `slack.com` | **78** | B | 30/21/9/18 | Yes | Yes | No | 165 | No | 0 | 870 ms |
| 38 | `linear.app` | **74** | B | 30/19/9/16 | Yes | Yes | No | 184 | No | 0 | 483 ms |
| 39 | `docker.com` | **71** | B | 30/0/25/16 | No | No | No | 0 | No | 3 | 1,014 ms |
| 40 | `clay.com` | **69** | C | 30/0/21/18 | No | No | No | 0 | No | 2 | 449 ms |
| 41 | `airtable.com` | **57** | C | 30/0/9/18 | No | No | No | 0 | No | 0 | 397 ms |
| 42 | `huggingface.co` | **57** | C | 30/0/9/18 | No | No | No | 0 | No | 0 | 210 ms |
| 43 | `paddle.com` | **57** | C | 30/0/9/18 | No | No | No | 0 | No | 0 | 472 ms |
| 44 | `anthropic.com` | **55** | C | 30/0/9/16 | No | No | No | 0 | No | 0 | 501 ms |
| 45 | `figma.com` | **55** | C | 18/0/21/16 | No | No | No | 0 | No | 1 | 764 ms |
| 46 | `miro.com` | **55** | C | 30/0/9/16 | No | No | No | 0 | No | 0 | 1,205 ms |
| 47 | `openai.com` | **55** | C | 30/0/9/16 | No | No | No | 0 | No | 0 | 662 ms |

### Excluded / WAF-Challenged (`error_retryable`, `$0` charged)
- `perplexity.ai` (HTTP `403`, 154 ms)
- `gusto.com` (HTTP `403`, 30 ms)
- `snowflake.com` (HTTP `403`, 145 ms)
