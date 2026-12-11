# Top 50 Enterprise SaaS Trust Center Benchmark

- **Audit Date**: 2026-12-10
- **Tool**: signalforge_mcp/b2b-trust-center-mcp (Build 0.1.2)
- **Config**: checkSubdomains=true, checkSecurityTxt=true, timeoutMs=10000, concurrency=5
- **Price**: $8 per 1,000 billable results
- **Wall Time**: 64.8 seconds
- **Sample**: 50 run records (45 billable, 5 retryable at $0). Matched 50 of 50 manifest domains (45 audited OK, 5 non-OK), with 0 manifest domains missing. Excluded 0 non-manifest records from benchmark statistics.

## Executive Findings

- **Score Distribution**: Average 58.0 / 100, median 64 / 100, range 0-93. Grades A 7, B 12, C 9, D 7, F 10.
- **Top Leaders**: cal.com (93 / A), asana.com (90 / A), postman.com (89 / A).

### Trust Center Platform Distribution

Found 34 (75.6%). Missing 11 (24.4%). NDA-gated 0 (0.0% of audited OK, 0.0% of trust centers found).

| Platform | Count | % of Audited OK |
|---|---:|---:|
| vanta | 6 | 13.3% |
| drata | 0 | 0.0% |
| safebase | 0 | 0.0% |
| secureframe | 0 | 0.0% |
| conveyor | 5 | 11.1% |
| whistic | 0 | 0.0% |
| custom | 23 | 51.1% |
| none | 11 | 24.4% |

### SOC 2 / ISO 27001 & Compliance Disclosure

- **SOC 2**: Any 35 (77.8%), Type II 26 (57.8%), Type I 1 (2.2%), unspecified type 9 (20.0%).
- **ISO 27001**: 27 (60.0%). Both SOC 2 and ISO 27001 27 (60.0%), neither 10 (22.2%).
- **Other disclosures**: GDPR 31 (68.9%), HIPAA 19 (42.2%), CCPA 18 (40.0%), PCI DSS 14 (31.1%), ISO 27018 12 (26.7%), ISO 27701 12 (26.7%), ISO 42001 11 (24.4%), SOC 3 11 (24.4%), ISO 27017 10 (22.2%), CSA STAR 6 (13.3%), FedRAMP 6 (13.3%), TX-RAMP 6 (13.3%), SOC 1 4 (8.9%), HITRUST 1 (2.2%).

### RFC 9116 security.txt Hygiene

- Published 30 (66.7%), valid 24 (53.3%), valid and active 24 (53.3%), expired 0 (0.0%).
- PGP-signed 4 (8.9%), with a policy URL 27 (60.0%), missing 15 (33.3%).

### Enterprise Controls Adoption

| Control | Count | % of Audited OK |
|---|---:|---:|
| SSO / SAML | 23 | 51.1% |
| Encryption at rest | 9 | 20.0% |
| Encryption in transit | 13 | 28.9% |
| Penetration testing | 14 | 31.1% |
| Bug bounty | 12 | 26.7% |
| Subprocessors listed | 8 | 17.8% |
| DPA available | 14 | 31.1% |

### Segment Breakdown

| Segment | Manifest Domains | Audited OK | Average Score | Trust Center Found | SOC 2 | ISO 27001 | Active security.txt |
|---|---:|---:|---:|---:|---:|---:|---:|
| Productivity & Collab | 14 | 13 | 71.5 | 84.6% | 92.3% | 84.6% | 61.5% |
| GTM & RevOps | 7 | 7 | 59.1 | 85.7% | 71.4% | 71.4% | 42.9% |
| DevTools & Cloud | 14 | 13 | 56.2 | 69.2% | 76.9% | 61.5% | 46.2% |
| Fintech & HR | 8 | 6 | 52.3 | 83.3% | 100.0% | 33.3% | 66.7% |
| Enterprise & Security | 2 | 2 | 40.0 | 50.0% | 50.0% | 0.0% | 50.0% |
| AI | 5 | 4 | 35.3 | 50.0% | 25.0% | 25.0% | 50.0% |

## Complete Ranked Leaderboard

Sub-scores show Trust Center Presence (25) / Certifications (35) / security.txt (15) / Enterprise Controls (25).

| # | Domain | Segment | Score | Grade | Sub-Scores | Platform | SOC 2 | ISO 27001 | security.txt | Controls (SSO/Sub/DPA) | Latency |
|---:|---|---|---:|:---:|---|---|---|---|---|---|---:|
| 1 | cal.com | Productivity & Collab | 93 | A | 25/35/15/18 | custom | SOC 2 Type II | Yes | Valid, active | Yes/Yes/Yes | 1444 ms |
| 2 | asana.com | Productivity & Collab | 90 | A | 25/35/15/15 | conveyor | SOC 2 Type II, SOC 2 Type I | Yes | Valid, active | Yes/Yes/No | 870 ms |
| 3 | postman.com | DevTools & Cloud | 89 | A | 25/35/15/14 | custom | SOC 2 Type II | Yes | Valid, active | Yes/No/Yes | 9503 ms |
| 4 | vercel.com | DevTools & Cloud | 88 | A | 25/35/15/13 | custom | SOC 2 | Yes | Valid, active | No/No/Yes | 8101 ms |
| 5 | hubspot.com | GTM & RevOps | 87 | A | 25/35/8/19 | conveyor | SOC 2 Type II | Yes | Invalid | Yes/No/Yes | 6661 ms |
| 6 | zapier.com | Productivity & Collab | 87 | A | 25/30/15/17 | conveyor | SOC 2 Type II | No | Valid, active | Yes/Yes/Yes | 2590 ms |
| 7 | linear.app | Productivity & Collab | 86 | A | 25/35/15/11 | vanta | SOC 2 Type II | Yes | Valid, active | Yes/No/Yes | 919 ms |
| 8 | slack.com | Productivity & Collab | 83 | B | 25/35/8/15 | custom | SOC 2 | Yes | Invalid | Yes/No/Yes | 4902 ms |
| 9 | figma.com | Productivity & Collab | 82 | B | 25/35/15/7 | conveyor | SOC 2 Type II | Yes | Valid, active | No/No/No | 2530 ms |
| 10 | zendesk.com | GTM & RevOps | 82 | B | 25/35/15/7 | custom | SOC 2 Type II | Yes | Valid, active | Yes/No/Yes | 4096 ms |
| 11 | clickup.com | Productivity & Collab | 82 | B | 15/35/15/17 | custom | SOC 2 Type II | Yes | Valid, active | Yes/No/No | 660 ms |
| 12 | intercom.com | GTM & RevOps | 80 | B | 25/35/15/5 | vanta | SOC 2 Type II | Yes | Valid, active | Yes/No/No | 991 ms |
| 13 | n8n.io | DevTools & Cloud | 79 | B | 25/20/15/19 | custom | SOC 2 | No | Valid, active | Yes/No/Yes | 9696 ms |
| 14 | miro.com | Productivity & Collab | 76 | B | 25/35/13/3 | custom | SOC 2 Type II | Yes | Valid, active | No/Yes/No | 9243 ms |
| 15 | supabase.com | DevTools & Cloud | 76 | B | 25/35/6/10 | custom | SOC 2 Type II | Yes | Invalid | No/No/Yes | 7401 ms |
| 16 | mongodb.com | DevTools & Cloud | 75 | B | 25/35/0/15 | conveyor | SOC 2 Type II | Yes | Missing | Yes/Yes/No | 9599 ms |
| 17 | netlify.com | DevTools & Cloud | 75 | B | 25/35/0/15 | custom | SOC 2 Type II | Yes | Missing | Yes/No/Yes | 7615 ms |
| 18 | webflow.com | Productivity & Collab | 71 | B | 15/35/5/16 | custom | SOC 2 Type II | Yes | Missing | Yes/No/No | 7315 ms |
| 19 | docker.com | DevTools & Cloud | 70 | B | 15/35/15/5 | custom | SOC 2 Type II | Yes | Valid, active | Yes/No/No | 476 ms |
| 20 | deel.com | Fintech & HR | 69 | C | 15/34/15/5 | custom | SOC 2 | Yes | Valid, active | Yes/No/No | 1333 ms |
| 21 | gong.io | GTM & RevOps | 67 | C | 25/35/0/7 | custom | SOC 2 | Yes | Missing | No/Yes/No | 761 ms |
| 22 | make.com | Productivity & Collab | 66 | C | 15/35/0/16 | custom | SOC 2 Type II | Yes | Missing | Yes/No/No | 3617 ms |
| 23 | paddle.com | Fintech & HR | 64 | C | 25/24/15/0 | vanta | SOC 2 | No | Valid, active | No/No/No | 3768 ms |
| 24 | plaid.com | Fintech & HR | 60 | C | 15/32/13/0 | custom | SOC 2 Type II | Yes | Valid, active | No/No/No | 4504 ms |
| 25 | github.com | DevTools & Cloud | 59 | C | 25/16/15/3 | custom | SOC 2 | No | Valid, active | No/Yes/No | 685 ms |
| 26 | shopify.com | Enterprise & Security | 57 | C | 15/34/8/0 | custom | SOC 2 Type II | No | Invalid | No/No/No | 9106 ms |
| 27 | openai.com | AI | 56 | C | 0/35/8/13 | none | SOC 2 Type II | Yes | Invalid | No/No/Yes | 7902 ms |
| 28 | ramp.com | Fintech & HR | 55 | C | 15/18/13/9 | custom | SOC 2 Type II | No | Valid, active | Yes/No/No | 8501 ms |
| 29 | brex.com | Fintech & HR | 54 | D | 15/26/0/13 | custom | SOC 2 Type II | No | Missing | Yes/No/No | 758 ms |
| 30 | gitlab.com | DevTools & Cloud | 50 | D | 15/35/0/0 | custom | SOC 2 Type II | Yes | Missing | No/No/No | 601 ms |
| 31 | monday.com | Productivity & Collab | 50 | D | 15/35/0/0 | custom | SOC 2 Type II | Yes | Missing | No/No/No | 9510 ms |
| 32 | airtable.com | Productivity & Collab | 48 | D | 0/35/0/13 | none | SOC 2 Type II | Yes | Missing | Yes/Yes/Yes | 1259 ms |
| 33 | mistral.ai | AI | 42 | D | 25/0/15/2 | vanta | No | No | Valid, active | No/No/Yes | 3907 ms |
| 34 | anthropic.com | AI | 40 | D | 25/0/15/0 | vanta | No | No | Valid, active | No/No/No | 1130 ms |
| 35 | clay.com | GTM & RevOps | 40 | D | 25/0/15/0 | vanta | No | No | Valid, active | No/No/No | 547 ms |
| 36 | sentry.io | DevTools & Cloud | 35 | F | 0/35/0/0 | none | SOC 2 Type II | Yes | Missing | No/No/No | 9695 ms |
| 37 | apollo.io | GTM & RevOps | 34 | F | 0/34/0/0 | none | SOC 2 | Yes | Missing | No/No/No | 1372 ms |
| 38 | salesforce.com | GTM & RevOps | 24 | F | 15/0/0/9 | custom | No | No | Missing | Yes/No/No | 7515 ms |
| 39 | datadoghq.com | DevTools & Cloud | 23 | F | 0/0/15/8 | none | No | No | Valid, active | Yes/No/No | 755 ms |
| 40 | okta.com | Enterprise & Security | 23 | F | 0/0/15/8 | none | No | No | Valid, active | Yes/No/No | 8094 ms |
| 41 | atlassian.com | Productivity & Collab | 15 | F | 0/0/15/0 | none | No | No | Valid, active | No/No/No | 2407 ms |
| 42 | rippling.com | Fintech & HR | 12 | F | 0/12/0/0 | none | SOC 2 | No | Missing | No/No/No | 9501 ms |
| 43 | cloudflare.com | DevTools & Cloud | 12 | F | 0/4/8/0 | none | No | No | Invalid | No/No/No | 1541 ms |
| 44 | huggingface.co | AI | 3 | F | 0/0/3/0 | none | No | No | Missing | No/No/No | 139 ms |
| 45 | twilio.com | DevTools & Cloud | 0 | F | 0/0/0/0 | none | No | No | Missing | No/No/No | 9598 ms |

## Excluded / Non-OK

### Retryable (error_retryable, $0 charge)

| Domain | Company | Segment | Status | HTTP Status | Latency |
|---|---|---|---|---:|---:|
| gusto.com | Gusto | Fintech & HR | error_retryable | 403 | 24 ms |
| notion.so | Notion | Productivity & Collab | error_retryable | 307 | 902 ms |
| perplexity.ai | Perplexity | AI | error_retryable | 403 | 503 ms |
| snowflake.com | Snowflake | DevTools & Cloud | error_retryable | 403 | 3004 ms |
| stripe.com | Stripe | Fintech & HR | error_retryable | 200 | 10006 ms |

### Definitive Non-OK (billable)

None.

- **Missing manifest domains**: None.
- **Unexpected domains**: None.
