# Top 24 AI & Tech Companies — Live Compensation, Remote Rate & Hiring Snapshot (Dec 2026)

- **Snapshot Date**: `2026-12-08` (UTC `2026-12-08T01:35:03.798Z`, single-day point-in-time snapshot)
- **Sample**: **24 companies**, **7,381 live open job postings** (100% untruncated full boards across Greenhouse, Lever, and Ashby public JSON APIs), **4,063 postings with complete USD annual base salary ranges** (plus 2 single-bound USD annual disclosures = 4,065 total USD annual entries)
- **Total Wall Time**: **47.1s** pure HTTP (zero headless browser, zero login)
- **CSV Dataset**: [`top24-ai-tech-jobs-2026-12.csv`](./top24-ai-tech-jobs-2026-12.csv)
- **Tool Used**: [`signalforge_mcp/ats-jobs-scraper-mcp`](https://apify.com/signalforge_mcp/ats-jobs-scraper-mcp) (v0.2, `$2 / 1,000 jobs`, `$0` on errors/404s)

## Key Empirical Findings (Single-Day Snapshot)

1. **AI Labs pay a ~$100k–$180k base-salary premium over traditional tech in disclosed US bands (base only, excluding equity)**:
   - **Anthropic**: **$401k** median engineering/research USD base (`n=234`, `78.0%` complete-range disclosure)
   - **OpenAI**: **$356k** median engineering/research USD base (`n=364`, `75.5%` disclosure)
   - **Perplexity**: **$313k** (`n=49`), **Sierra**: **$285k** (`n=46`), **Replit**: **$273k** (`n=14`), **Harvey**: **$270k** (`n=92`), **Cohere**: **$258k** (`n=13`)
   - High-growth SaaS/Fintech cluster around **$200k–$249k** (`ramp` $249k, `airbnb` $239k, `cloudflare` $230k, `brex` $217k, `databricks` $214k, `robinhood` $213k, `coinbase` $202k, `notion` $200k).
2. **Only 3 of 24 companies explicitly label >30% of open postings as strictly remote — with an important ATS metadata caveat**:
   - **Linear** (`93.5%`), **Coinbase** (`83.4%`), and **Cohere** (`65.8%`) are the only three boards above 30% strictly remote (`workplaceType === "remote"`).
   - Among Ashby/Lever boards with structured workplace tags, most remaining roles are explicitly tagged hybrid or onsite: **OpenAI** (`4.1%` remote, `69.5%` hybrid, `3.2%` onsite, `23.2%` unspecified), **Sierra** (`9.0%` remote, `89.4%` onsite), **Harvey** (`6.4%` remote, `78.2%` hybrid), **Palantir** (`0.3%` remote, `63.2%` hybrid, `36.4%` onsite).
   - **Important Greenhouse caveat**: Greenhouse does not expose a standardized `workplaceType` field, so non-remote postings that only list a city (e.g., `San Francisco, CA`) without explicit `Hybrid`/`On-site` keywords are classified as **`unspecified`** rather than `onsite` (e.g., **Anthropic** `9.4%` remote / `90.6%` unspecified; **Scale AI**, **Brex**, **Robinhood**, **MongoDB** `0.0%` remote / `100.0%` unspecified). A low explicit remote share on Greenhouse does not automatically mean 100% mandatory onsite; the CSV separates `unspecified_workplace_pct` alongside `strict_remote_pct`, `remote_eligible_pct`, `hybrid_pct`, and `onsite_pct`.
   - *(Ashby note: Ashby boards frequently set `isRemote: true` on hybrid jobs that list a secondary remote location; this table reports strict `workplaceType === "remote"` while preserving `remote_eligible_pct` in the CSV.)*
3. **Low Entry-Level / Intern Share in Active AI Lab Openings**:
   - Entry-level / intern share of open roles in this Dec 8 snapshot: **Cohere** `0.0%`, **Linear** `0.0%`, **LangChain** `0.0%`, **Anthropic** `0.3%`, **OpenAI** `1.0%`, **Cloudflare** `1.7%`, **Databricks** `1.7%`, **Datadog** `1.8%`.
   - By contrast, **Palantir** (`15.2%`), **Robinhood** (`12.9%`), and **Coinbase** (`11.5%`) maintain double-digit entry-level share.
4. **Salary Disclosure & Geographic Caveat**:
   - **Chime** (`98.7%`), **Ramp** (`87.0%`), **Replit** (`86.5%`), **Perplexity** (`84.6%`), and **LangChain** (`81.7%`) lead inline USD base-range disclosure; **Stripe** shows `0.9%` because Stripe renders pay bands via an interactive location selector rather than inline in Greenhouse job HTML.
   - Disclosed USD base ranges are skewed toward US jurisdictions with pay-transparency laws (CA, NY, WA, CO) and exclude equity/bonuses.

## Complete 24-Company Leaderboard

Sorted by median USD annual base midpoint across Engineering / Research / AI / ML / Developer titles. `Salary Disclosure (n)` counts complete `min–max` USD annual base ranges (sum = **4,063** across all 24 companies; 2 additional postings have single-bound USD annual pay). `Unspecified Workplace` shows the share of postings without an explicit remote, hybrid, or onsite label.

| # | Company | ATS | Live Jobs | Eng/Research Base Median (n) | All-Roles Base Median | Salary Disclosure (n) | Strictly Remote | Unspecified Workplace | Entry / Intern Share |
|---:|---|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | `anthropic` | greenhouse | 682 | **$401k** (234) | $352k | 78% (532) | 9.4% | 90.6% | 0.3% |
| 2 | `openai` | ashby | 886 | **$356k** (364) | $308k | 75.5% (669) | 4.1% | 23.2% | 1% |
| 3 | `perplexity` | ashby | 143 | **$312k** (49) | $260k | 84.6% (121) | 3.5% | 45.4% | 2.1% |
| 4 | `sierra` | ashby | 199 | **$285k** (46) | $259k | 56.3% (112) | 9% | 0.1% | 2% |
| 5 | `replit` | ashby | 37 | **$272k** (14) | $262k | 86.5% (32) | 8.1% | 0.0% | 5.4% |
| 6 | `harvey` | ashby | 357 | **$270k** (92) | $230k | 69.5% (248) | 6.4% | 14.6% | 2% |
| 7 | `cohere` | ashby | 111 | **$258k** (13) | $250k | 36% (40) | 65.8% | 6.3% | 0% |
| 8 | `ramp` | ashby | 185 | **$249k** (38) | $218k | 87% (161) | 16.8% | 0.0% | 7.6% |
| 9 | `linear` | ashby | 31 | **$245k** (2) | $203k | 38.7% (12) | 93.5% | 0.0% | 0% |
| 10 | `scaleai` | greenhouse | 159 | **$243k** (53) | $229k | 70.4% (112) | 0% | 100.0% | 2.5% |
| 11 | `airbnb` | greenhouse | 192 | **$238k** (36) | $214k | 55.2% (106) | 10.4% | 89.6% | 6.3% |
| 12 | `cloudflare` | greenhouse | 539 | **$230k** (67) | $230k | 28.9% (156) | 0.2% | 24.8% | 1.7% |
| 13 | `brex` | greenhouse | 263 | **$217k** (49) | $182k | 79.8% (210) | 0% | 100.0% | 8.4% |
| 14 | `databricks` | greenhouse | 838 | **$214k** (249) | $214k | 49.3% (413) | 9.5% | 90.5% | 1.7% |
| 15 | `stripe` | greenhouse | 741 | **$213k** (5) | $200k | 0.9% (7) | 15.4% | 84.3% | 4.7% |
| 16 | `robinhood` | greenhouse | 178 | **$213k** (66) | $180k | 74.7% (133) | 0% | 100.0% | 12.9% |
| 17 | `langchain` | ashby | 104 | **$208k** (32) | $215k | 81.7% (85) | 25% | 2.0% | 0% |
| 18 | `coinbase` | greenhouse | 253 | **$202k** (83) | $202k | 67.6% (171) | 83.4% | 6.7% | 11.5% |
| 19 | `notion` | ashby | 173 | **$200k** (31) | $224k | 47.4% (82) | 0.6% | 38.7% | 2.3% |
| 20 | `chime` | greenhouse | 77 | **$188k** (26) | $181k | 98.7% (76) | 1.3% | 98.7% | 1.3% |
| 21 | `mongodb` | greenhouse | 433 | **$187k** (56) | $156k | 35.8% (155) | 0% | 100.0% | 3.7% |
| 22 | `datadog` | greenhouse | 390 | **$175k** (44) | $144k | 55.1% (215) | 16.2% | 83.8% | 1.8% |
| 23 | `palantir` | lever | 302 | **$168k** (113) | $155k | 63.2% (191) | 0.3% | 0.1% | 15.2% |
| 24 | `spotify` | lever | 108 | **$162k** (6) | $165k | 22.2% (24) | 23.1% | 0.0% | 4.6% |
