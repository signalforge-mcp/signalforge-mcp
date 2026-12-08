# 20 Iconic AI Papers & Public Specs — Pure-HTTP PDF to Markdown & RAG Benchmark (Dec 2026)

- **Snapshot Date**: `2026-12-08` (UTC `2026-12-08T06:22:15.510Z`, single-run live HTTP benchmark)
- **Corpus**: **20 public PDFs** (**16** landmark arXiv AI/ML papers passed as `/abs/` HTML URLs + **4** direct `.pdf` government/IETF specifications: NIST AI RMF, NIST CSF 2.0, IETF RFC 9110, IETF RFC 9114)
- **Totals (20/20 `ok`, 0 truncated)**:
  - **Pages extracted**: **874 pages** (`874/874`)
  - **Raw PDF payload**: **49.27 MiB** (`51,666,676` bytes) → **Clean Markdown**: **2.42 MiB** (`2,535,745` UTF-8 bytes) — **20.4x** aggregate byte reduction (**15.5x** per-document median)
  - **Words / Estimated tokens (`chars / 4` heuristic)**: **391,960 words** (~**628,255** estimated tokens)
  - **Page-cited RAG chunks (`chunkSize=1000`, `chunkOverlap=150`)**: **3,122 chunks**
  - **Total wall time (`concurrency=4`)**: **30.87s** (median per-document latency: **2,557 ms**; arXiv `/abs/` auto-follow median: **2,002 ms**; direct `.pdf` median: **6,924 ms**)
- **CSV Dataset**: [`top20-ai-papers-specs-pdf-benchmark-2026-12.csv`](./top20-ai-papers-specs-pdf-benchmark-2026-12.csv)
- **Tool Used**: [`signalforge_mcp/pdf-to-markdown-mcp`](https://apify.com/signalforge_mcp/pdf-to-markdown-mcp) (pure Node + `unpdf`, `$2.50 / 1,000 PDFs`, `$0` on failed/encrypted/scanned-only URLs)

## Key Empirical Findings

1. **Image-heavy ML papers shrink 50x–177x from raw PDF to clean Markdown**:
   - **DDPM (`2006.11239`, 25 pages)**: `10,027 KB` PDF → `57 KB` Markdown (**176.8x** smaller) because high-resolution generated sample grids account for >99% of the binary payload.
   - **Chinchilla (`2203.15556`, 36 pages)**: `5,864 KB` → `97 KB` (**60.7x** smaller); **Attention Is All You Need (`1706.03762`, 15 pages)**: `2,163 KB` → `39 KB` (**55.5x** smaller).
   - Text-dense specs without bitmaps compress less dramatically yet still shed PDF object/font overhead: **ReAct** (**5.8x**), **IETF RFC 9110** (**6.2x**), **Chain-of-Thought** (**6.5x**).
2. **16/16 arXiv `/abs/` HTML links auto-resolved without a headless browser**:
   - Passing an arXiv abstract URL (`https://arxiv.org/abs/...`) automatically follows to the PDF binary (`resolved_from_html=true`) in a single SSRF-guarded HTTP pipeline, keeping median end-to-end download + parse latency at **2,002 ms** across 16 papers (including 75-page **GPT-3** in `4,588 ms` and 86-page **DeepSeek-R1** in `3,161 ms`).
3. **Long multi-hundred-page specs stay untruncated and chunk cleanly with page provenance**:
   - **IETF RFC 9110 (HTTP Semantics, 194 pages)** parsed into `452 KB` of Markdown and **581 page-cited RAG chunks** (`output_truncated=false`) in `14.5s`.
   - Across all 20 documents (`874` pages), `concurrency=4` finished in **30.87s** wall time with zero browser instances and zero proxy spend (at Apify PPE `$2.50 / 1,000 PDFs`, processing all 20 PDFs costs **$0.05**).

## Methodology & Scope Caveats

- **Environment**: Executed via the production ESM bundle (`actors/pdf-to-markdown-mcp/dist/main.js`, `runBatch`, `concurrency=4`, `maxOutputChars=1,000,000`) on a local workstation over standard broadband; `latency_ms` includes live public HTTP download plus in-process `unpdf` parsing (Apify cloud runs add container startup time on cold Batch starts).
- **Embedded text only (no OCR)**: This pipeline targets born-digital PDFs with embedded text streams. Scanned image-only PDFs are classified as `no_embedded_text` at `$0` charge rather than OCR'd.
- **Math & complex tables**: Embedded-text extraction converts text streams to clean Markdown and linearizes multi-column layouts/equations; it does not reconstruct LaTeX ASTs or complex visual diagrams (use a VLM/OCR pipeline if equation LaTeX fidelity is required).
- **Token estimate**: `est_tokens_chars_div_4` is a simple `round(markdown_chars / 4)` heuristic for sizing context windows, not a model-specific BPE count.

## Complete 20-Document Leaderboard (Sorted by Page Count)

All totals are exact sums of the 20 rows in [`top20-ai-papers-specs-pdf-benchmark-2026-12.csv`](./top20-ai-papers-specs-pdf-benchmark-2026-12.csv).

| # | Document | Source | Pages | Raw PDF | Markdown | Byte Ratio | Words | RAG Chunks (1000/150) | Latency |
|---:|---|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | `rfc-9110-http` | Direct `.pdf` | 194 | 2,791 KB | 452 KB | **6.2x** | 71,309 | 581 | 14,489 ms |
| 2 | `deepseek-r1-2025` | arXiv `/abs/` | 86 | 4,917 KB | 232 KB | **21.2x** | 34,357 | 288 | 3,161 ms |
| 3 | `gpt3-2020` | arXiv `/abs/` | 75 | 6,609 KB | 234 KB | **28.2x** | 38,096 | 295 | 4,588 ms |
| 4 | `rfc-9114-http3` | Direct `.pdf` | 57 | 1,158 KB | 136 KB | **8.5x** | 21,832 | 173 | 11,245 ms |
| 5 | `nist-ai-rmf-2023` | Direct `.pdf` | 48 | 1,901 KB | 105 KB | **18.1x** | 15,897 | 136 | 2,602 ms |
| 6 | `cot-2022` | arXiv `/abs/` | 43 | 871 KB | 134 KB | **6.5x** | 22,639 | 168 | 1,638 ms |
| 7 | `chinchilla-2022` | arXiv `/abs/` | 36 | 5,864 KB | 97 KB | **60.7x** | 15,273 | 122 | 4,462 ms |
| 8 | `mamba-2023` | arXiv `/abs/` | 36 | 1,141 KB | 135 KB | **8.4x** | 21,427 | 168 | 1,748 ms |
| 9 | `flashattention-2022` | arXiv `/abs/` | 34 | 2,569 KB | 114 KB | **22.5x** | 18,371 | 140 | 3,007 ms |
| 10 | `constitutional-ai-2022` | arXiv `/abs/` | 34 | 2,039 KB | 117 KB | **17.4x** | 19,080 | 146 | 3,463 ms |
| 11 | `react-2022` | arXiv `/abs/` | 33 | 619 KB | 106 KB | **5.8x** | 16,800 | 135 | 1,640 ms |
| 12 | `nist-csf-2-2024` | Direct `.pdf` | 32 | 1,483 KB | 67 KB | **22.1x** | 9,393 | 87 | 2,512 ms |
| 13 | `dpo-2023` | arXiv `/abs/` | 27 | 1,269 KB | 92 KB | **13.7x** | 15,142 | 115 | 1,683 ms |
| 14 | `lora-2021` | arXiv `/abs/` | 26 | 1,572 KB | 82 KB | **19.1x** | 13,650 | 103 | 2,203 ms |
| 15 | `qlora-2023` | arXiv `/abs/` | 26 | 1,040 KB | 86 KB | **12.1x** | 14,024 | 108 | 1,801 ms |
| 16 | `ddpm-2020` | arXiv `/abs/` | 25 | 10,027 KB | 57 KB | **176.8x** | 8,690 | 71 | 5,152 ms |
| 17 | `rag-2020` | arXiv `/abs/` | 19 | 865 KB | 68 KB | **12.7x** | 9,910 | 86 | 1,618 ms |
| 18 | `bert-2018` | arXiv `/abs/` | 16 | 757 KB | 63 KB | **12x** | 10,146 | 79 | 1,624 ms |
| 19 | `transformer-2017` | arXiv `/abs/` | 15 | 2,163 KB | 39 KB | **55.5x** | 6,120 | 48 | 2,861 ms |
| 20 | `resnet-2015` | arXiv `/abs/` | 12 | 800 KB | 59 KB | **13.7x** | 9,804 | 73 | 1,664 ms |
| — | **Total / Aggregate (20 docs)** | **16 arXiv + 4 Direct** | **874** | **49.27 MiB** | **2.42 MiB** | **20.4x** | **391,960** | **3,122** | **30.87s wall** |
