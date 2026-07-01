# ORE Data Dictionary

Public map of ORE data sources, fields, joins, freshness, and indexing paths. Generated on 2026-07-01 from ORE Discord source mentions, official ORE GitHub repos, public ORE API samples, current public pages, and on-chain program IDLs.

This repo does not contain raw Discord messages, user-private data, cookies, tokens, or private refinORE records. Discord was used only to discover source names/links and to count coverage.

## Fast Source Map

| Use case | Best source | Why |
| --- | --- | --- |
| Round history and motherlode hits | `api.ore.supply/events/reset` and `api.ore.supply/events/motherlode` | Already event-shaped with round fields and usernames. Cross-check against on-chain `ResetEvent` for canonical backfills. |
| Canonical current protocol state | Solana RPC accounts for ORE program | Board, Treasury, Config, Round, Miner, Automation accounts are the source of truth. |
| Program fields and parsing | `regolith-labs/*/api/idl.json` plus Rust structs | IDLs list instructions/accounts/events; Rust state files include comments, PDA seeds, and constants. |
| Market price/liquidity | DexScreener, CoinGecko, CMC, Jupiter, Birdeye, Pyth | Use more than one source; Discord history flagged discrepancies across providers. |
| Dashboard/research metrics | ore.fyi, Blockworks, Dune, ORE Stats, Hawg | Good for human analytics and comparison, but validate important numbers against API/on-chain data. |
| User/product automation data | refinORE, Smelted, Ruby, MineMore/OREStack, Accumulana | Product-level overlays; only publish aggregate or consented data. |

## Core Units

| Unit | Scale | Used by |
| --- | --- | --- |
| lamports | 1 SOL = 1,000,000,000 lamports | SOL deployed, winnings, vaulted, liquidity, fees. |
| ORE grams | 1 ORE = 100,000,000,000 grams | ORE minted, motherlode, buried, shared, staking balances. |
| round square | 0-24 | 5x5 mining board indexes. |
| slot | Solana slot | Round start/end, entropy sampling, transaction ordering. |
| unix seconds | UTC epoch seconds | `ts`, claim/deposit timestamps. |

## Public Repo Layout

- [`sources/`](sources/) - each upstream source, owner, endpoint, cadence, timeline, limitations.
- [`fields/`](fields/) - field dictionaries for API events, on-chain accounts/events, staking/LST/boost.
- [`pipelines/`](pipelines/) - suggested ingestion, joins, freshness, and validation.
- [`schemas/`](schemas/) - normalized SQL schema and machine-readable source registry.
- [`provenance.md`](provenance.md) - methodology and sanitized Discord coverage.

## Important Caveats

- Public ORE API endpoints are observed public interfaces, not a published OpenAPI contract.
- Community analytics sites are useful discovery and UX sources, but not canonical for financial/accounting use.
- On-chain account parsing should be pinned to a Git commit or IDL version.
- Do not republish raw Discord dumps or private product-user mappings.
