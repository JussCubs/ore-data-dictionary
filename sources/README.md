# Sources

| Source | URL | Category | Data | Cadence | Limitations |
| --- | --- | --- | --- | --- | --- |
| ORE official site/app | https://ore.com | official-ui | Mining app, staking app, protocol docs, live UI stats, announcements. | UI updates near realtime from app-side RPC/API calls. | UI labels can move faster than public endpoint docs; scrape sparingly and prefer underlying APIs. |
| api.ore.supply | https://api.ore.supply | official-api | Round reset events, motherlode hits, buybacks/buywalls, liquidity events, top miner stats, public ORE chat history. | Round/event driven; reset feed updates after round reset, roughly ORE round cadence. | Cloudflare/rate limits; no formal public OpenAPI spec observed; some previously observed endpoints now 404. |
| regolith-labs GitHub | https://github.com/regolith-labs/ore | official-code | Source, IDL, Rust SDK helpers, account layouts, event structs, constants, program IDs. | Commit driven. | Source describes interfaces; it is not an indexed historical dataset. |
| Solana RPC / WebSocket | https://solana.com/docs/rpc | onchain-primary | Program accounts, token accounts, signatures, transactions, logs, account subscriptions. | Slot/realtime depending on provider. | Needs binary decoding from IDL/Rust structs; high-volume backfills should use paid/archive RPC or indexer. |
| Helius RPC, webhooks, enhanced transactions | https://www.helius.dev | onchain-indexer | RPC, transaction history, raw/enhanced webhooks, token and wallet APIs. | Realtime webhooks or API polling. | Paid usage and rate limits; enhanced parsers may lag new custom program layouts. |
| ore.fyi | https://ore.fyi/ | analytics | Live stats and narrative metrics: supply, emissions, staking APY, refinery, mining, motherlode, production cost. | Live site refresh; exact backend cadence not publicly documented. | Useful for human-readable metrics, but not a formal API contract. |
| Blockworks Analytics - Ore | https://blockworks.com/analytics/ore | analytics | Financials, buybacks, token, staking, mining activity, miner behavior, investors/treasury charts. | Dashboard cadence controlled by Blockworks. | Good for research/dashboard use; raw export/API access may require Blockworks product access. |
| Dune - n2scapital/ore | https://dune.com/n2scapital/ore | analytics | SQL-backed on-chain dashboard metrics. | Dune query refresh cadence. | Discord mentions said some Dune charts were slow or stale; inspect query freshness before use. |
| ORE Stats | https://www.ore-stats.com/portfolio | community-analytics | Portfolio and miner analytics pages. | Site dependent. | Community site; validate against on-chain/API before relying on money-sensitive metrics. |
| hawg.win miners | https://hawg.win/miners | community-analytics | Miner pages and comparative analytics. | Site dependent. | Community site; no public schema verified. |
| Market screeners | https://dexscreener.com/solana/ggadtfbqdgjozz3fp7zrtofgwnrs4e6mczmmd5ni1mxj | market-data | Price, volume, liquidity, pools, market cap, token metadata, oracle readings. | Provider dependent, often seconds to minutes. | Discord history includes source discrepancies. Never treat one market source as definitive. |
| Solscan | https://solscan.io/token/oreoU2P8bN6jkk3jbaiVxYnG1dCXcYxwhwyK9jSybcp | explorer | Explorer account, token, transaction, holder views. | Indexer dependent. | Explorer parsers can lag custom layouts after migrations; use RPC/IDL for canonical decoding. |
| refinORE | https://automine.refinore.com | third-party-miner | Automining sessions, strategies, user/miner analytics for refinORE users. | Product database and on-chain polling. | Private user data must not be public. Public docs should only describe source type and normalized joins. |
| Third-party miners | https://www.smelted.xyz/ | third-party-miner | Automation strategy state, mining runs, user balances/analytics depending on product. | Product dependent. | Usually not canonical for protocol-wide data. Treat as product-level overlays on chain/API data. |

## Official Links Seed

The ORE Discord `links` channel listed these public official or common links during the inventory:

| Name | URL |
| --- | --- |
| Home | https://ore.com |
| ORE app / legacy host | https://ore.supply |
| ORE mint | https://solscan.io/token/oreoU2P8bN6jkk3jbaiVxYnG1dCXcYxwhwyK9jSybcp |
| ORE X | https://x.com/ORE |
| Hardhat Chad X | https://x.com/HardhatChad |
| CoinGecko | https://www.coingecko.com/en/coins/ore |
| CoinMarketCap | https://coinmarketcap.com/currencies/ore-new/ |
| DexScreener | https://dexscreener.com/solana/ggadtfbqdgjozz3fp7zrtofgwnrs4e6mczmmd5ni1mxj |
| Solscan token | https://solscan.io/token/oreoU2P8bN6jkk3jbaiVxYnG1dCXcYxwhwyK9jSybcp |
| Blockworks Analytics | https://blockworks.com/analytics/ore |
| GitHub | https://github.com/regolith-labs/ore |
