# Analytics and Community Data Sources

These sources were surfaced by ORE Discord mentions and public link pages. Use them for discovery, UX checks, and cross-validation. For canonical accounting, fall back to ORE API plus Solana RPC/IDL decoding.

| Source | URL | Fields/metrics to expect | Aggregation | Cadence | Limitations |
| --- | --- | --- | --- | --- | --- |
| ore.fyi | https://ore.fyi/ | Supply, net emissions, liquidity, volume, staking APY, refining APR, buyback reserve, unclaimed/refined ORE, deployed SOL, miners, production cost, motherlode. | Dashboard aggregates, many metrics from rolling/current windows. | Live dashboard; exact backend cadence not documented. | No formal public API contract observed. |
| Blockworks Analytics - Ore | https://blockworks.com/analytics/ore | Financials, buybacks, token metrics, staking, mining activity, miner behavior, investors/treasury. | Dashboard/chart aggregates. | Blockworks-controlled refresh. | Raw export/API may require account access. |
| Dune n2scapital/ore | https://dune.com/n2scapital/ore | SQL-derived on-chain charts. | Dune query aggregations. | Dune refresh cadence. | Check query freshness; Discord mentioned slow/stale Dune charts. |
| ORE Stats | https://www.ore-stats.com/portfolio | Portfolio/miner analytics. | Site-defined per-wallet/miner summaries. | Site dependent. | Community site; validate important numbers. |
| Hawg miners | https://hawg.win/miners | Miner analytics/comparisons. | Site-defined miner summaries. | Site dependent. | Community site; no public schema verified. |
| my-ORE | https://www.my-ore.com/ | Personal mining analytics. | Site-defined. | Site dependent. | Community site; validate joins. |
| ore-mining.xyz | Site currently returned 404 during 2026-07-01 verification. | Mining analytics mentioned in Discord. | Site-defined. | Unknown while offline. | Keep as provenance only unless it comes back online. |
| Accumulana ORE | https://ore.accumulana.com/ | Autominer/miner product analytics. | Product-defined. | Product dependent. | Third-party product data, not protocol-wide canonical. |
| refinORE | https://automine.refinore.com | Automining sessions, strategies, Roberto/custom scripts, product analytics. | Private product DB plus on-chain joins. | Product dependent. | Do not publish private user rows. |
| Smelted | https://www.smelted.xyz/ | Autominer/product-level mining data. | Product-defined. | Product dependent. | Third-party product data. |
