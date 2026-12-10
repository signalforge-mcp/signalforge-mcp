#!/usr/bin/env bash
# Add all 6 SignalForge Streamable HTTP MCP servers to Claude Code CLI.
# Requires APIFY_API_TOKEN to be set in your environment.
set -euo pipefail

: "${APIFY_API_TOKEN:?Set APIFY_API_TOKEN first (from https://console.apify.com/settings/integrations)}"

claude mcp add --transport http signalforge-pdf-markdown \
  https://signalforge-mcp--pdf-to-markdown-mcp.apify.actor/mcp \
  --header "Authorization: Bearer ${APIFY_API_TOKEN}"

claude mcp add --transport http signalforge-ats-jobs \
  https://signalforge-mcp--ats-jobs-scraper-mcp.apify.actor/mcp \
  --header "Authorization: Bearer ${APIFY_API_TOKEN}"

claude mcp add --transport http signalforge-geo-auditor \
  https://signalforge-mcp--ai-search-geo-auditor-mcp.apify.actor/mcp \
  --header "Authorization: Bearer ${APIFY_API_TOKEN}"

claude mcp add --transport http signalforge-b2b-verifier \
  https://signalforge-mcp--b2b-domain-verifier-mcp.apify.actor/mcp \
  --header "Authorization: Bearer ${APIFY_API_TOKEN}"

claude mcp add --transport http signalforge-shopify-intel \
  https://signalforge-mcp--shopify-store-intel.apify.actor/mcp \
  --header "Authorization: Bearer ${APIFY_API_TOKEN}"

claude mcp add --transport http signalforge-trust-center \
  https://signalforge-mcp--b2b-trust-center-mcp.apify.actor/mcp \
  --header "Authorization: Bearer ${APIFY_API_TOKEN}"
