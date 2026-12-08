# Top 24 AI & Tech Companies — Live Compensation, Remote Rate & Hiring Benchmark (Dec 2026)

- **Audit Date**: `2026-12-08` (UTC `2026-12-08T01:35:03.798Z`)
- **Sample**: **24 companies**, **7,381 live open job postings** (100% untruncated full boards across Greenhouse, Lever, and Ashby public JSON APIs), **4,065 postings with USD annual base salary ranges**
- **Total Wall Time**: **47.1s** pure HTTP (zero headless browser, zero login)
- **CSV Dataset**: [`top24-ai-tech-jobs-2026-12.csv`](./top24-ai-tech-jobs-2026-12.csv)
- **Tool Used**: [`signalforge_mcp/ats-jobs-scraper-mcp`](https://apify.com/signalforge_mcp/ats-jobs-scraper-mcp) (v0.2, `$2 / 1,000 jobs`, `$0` on errors/404s)

## Key Empirical Findings

1. **AI Labs pay a ~$100k–$180k base-salary premium over traditional tech (base only, excluding equity)**:
   - **Anthropic**: **$401k** median engineering/research USD base (`n=234`, `78.0%` salary disclosure)
   - **OpenAI**: **$356k** median engineering/research USD base (`n=364`, `75.5%` salary disclosure)
   - **Perplexity**: **$313k** (`n=49`), **Sierra**: **$285k** (`n=46`), **Replit**: **$273k** (`n=14`), **Harvey**: **$270k** (`n=92`), **Cohere**: **$258k** (`n=13`)
   - High-growth SaaS/Fintech cluster around **$200k–$249k** (`ramp` $249k, `airbnb` $239k, `cloudflare` $230k, `brex` $217k, `databricks` $214k, `robinhood` $213k, `coinbase` $202k, `notion` $200k).
2. **Strictly Remote roles are nearly extinct outside 3 outliers**:
   - **Linear** (`93.5%`), **Coinbase** (`83.4%`), and **Cohere** (`65.8%`) are the only three companies above 30% strictly remote (`workplaceType === "remote"`).
   - Major AI labs and fintechs are overwhelmingly in-office/hybrid: **OpenAI** `4.1%` strictly remote, **Perplexity** `3.5%`, **Anthropic** `9.4%`, **Scale AI** `0.0%`, **Brex** `0.0%`, **Robinhood** `0.0%`, **MongoDB** `0.0%`, **Cloudflare** `0.2%`, **Palantir** `0.3%`.
   - *(Methodology note: Ashby boards frequently set `isRemote: true` on hybrid jobs that list a secondary remote location; this table reports strict `workplaceType === "remote"` alongside `remote_eligible_pct` in the CSV to avoid conflating hybrid with fully remote.)*
3. **The Entry-Level / Junior Hiring Cliff at AI Labs**:
   - Entry-level / intern share of open roles: **Cohere** `0.0%`, **Linear** `0.0%`, **LangChain** `0.0%`, **Anthropic** `0.3%`, **OpenAI** `1.0%`, **Cloudflare** `1.7%`, **Databricks** `1.7%`, **Datadog** `1.8%`.
   - By contrast, **Palantir** (`15.2%`), **Robinhood** (`12.9%`), and **Coinbase** (`11.5%`) maintain double-digit entry-level pipelines.
4. **Salary Transparency Note**:
   - **Chime** (`98.7%`), **Ramp** (`87.0%`), **Replit** (`86.5%`), **Perplexity** (`84.6%`), and **LangChain** (`81.7%`) lead inline USD base disclosure; **Stripe** shows `0.9%` because Stripe renders pay bands via an interactive location selector rather than inline in Greenhouse job HTML.

## Complete 24-Company Leaderboard

Sorted by median USD annual base midpoint across Engineering / Research / AI / ML / Developer titles.

| # | Company | ATS | Live Jobs | Eng/Research Base Median (n) | All-Roles Base Median | Salary Disclosure | Strictly Remote | Entry / Intern Share |
|---:|---|---|---:|---:|---:|---:|---:|---:|
| 1 | `anthropic` | greenhouse | 682 | **$401k** (234) | $353k | 78% | 9.4% | 0.3% |
| 2 | `openai` | ashby | 886 | **$356k** (364) | $308k | 75.5% | 4.1% | 1% |
| 3 | `perplexity` | ashby | 143 | **$313k** (49) | $260k | 84.6% | 3.5% | 2.1% |
| 4 | `sierra` | ashby | 199 | **$285k** (46) | $259k | 56.3% | 9% | 2% |
| 5 | `replit` | ashby | 37 | **$273k** (14) | $263k | 86.5% | 8.1% | 5.4% |
| 6 | `harvey` | ashby | 357 | **$270k** (92) | $230k | 69.5% | 6.4% | 2% |
| 7 | `cohere` | ashby | 111 | **$258k** (13) | $250k | 36% | 65.8% | 0% |
| 8 | `ramp` | ashby | 185 | **$249k** (38) | $218k | 87% | 16.8% | 7.6% |
| 9 | `linear` | ashby | 31 | **$245k** (2) | $203k | 38.7% | 93.5% | 0% |
| 10 | `scaleai` | greenhouse | 159 | **$243k** (53) | $229k | 70.4% | 0% | 2.5% |
| 11 | `airbnb` | greenhouse | 192 | **$239k** (36) | $214k | 55.2% | 10.4% | 6.3% |
| 12 | `cloudflare` | greenhouse | 539 | **$230k** (67) | $230k | 28.9% | 0.2% | 1.7% |
| 13 | `brex` | greenhouse | 263 | **$217k** (49) | $182k | 79.8% | 0% | 8.4% |
| 14 | `databricks` | greenhouse | 838 | **$214k** (249) | $214k | 49.3% | 9.5% | 1.7% |
| 15 | `stripe` | greenhouse | 741 | **$213k** (5) | $200k | 0.9% | 15.4% | 4.7% |
| 16 | `robinhood` | greenhouse | 178 | **$213k** (66) | $181k | 74.7% | 0% | 12.9% |
| 17 | `langchain` | ashby | 104 | **$208k** (32) | $215k | 81.7% | 25% | 0% |
| 18 | `coinbase` | greenhouse | 253 | **$202k** (83) | $202k | 67.6% | 83.4% | 11.5% |
| 19 | `notion` | ashby | 173 | **$200k** (31) | $224k | 47.4% | 0.6% | 2.3% |
| 20 | `chime` | greenhouse | 77 | **$188k** (26) | $181k | 98.7% | 1.3% | 1.3% |
| 21 | `mongodb` | greenhouse | 433 | **$187k** (56) | $156k | 35.8% | 0% | 3.7% |
| 22 | `datadog` | greenhouse | 390 | **$175k** (44) | $145k | 55.1% | 16.2% | 1.8% |
| 23 | `palantir` | lever | 302 | **$168k** (113) | $155k | 63.2% | 0.3% | 15.2% |
| 24 | `spotify` | lever | 108 | **$162k** (6) | $165k | 22.2% | 23.1% | 4.6% |
