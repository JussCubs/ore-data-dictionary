# Pipelines

## Recommended Layers

1. `raw_api_events` - append raw `api.ore.supply` event rows by endpoint/page.
2. `raw_chain_transactions` - store signatures, slots, blockTime, logs, and account keys for ORE program transactions.
3. `decoded_events` - decode ORE/stake events with pinned IDLs.
4. `account_snapshots` - periodic/current account snapshots for Board, Treasury, Config, Miner, Automation, Stake, Boost.
5. `normalized_facts` - round, deploy, claim, buyback, miner, staking, and market tables.
6. `analytics_marts` - production cost, motherlode odds, revenue, miner behavior, retention, dashboards.

## Freshness

| Data | Suggested cadence | Reason |
| --- | --- | --- |
| Current Board/Treasury | 15-60 seconds or account subscription | Drives live round and mining dashboard state. |
| Reset/motherlode API pages | 1-2 minutes | Rounds are roughly minute-scale; avoid hammering Cloudflare. |
| On-chain logs/signatures | Realtime logs plus hourly reconciliation | Catch events immediately, then verify finality. |
| Market prices | 30-120 seconds | Provider-dependent price/route changes. |
| Long backfills | Batch with rate limits and checkpoints | RPC/API limits and closed round accounts require careful recovery. |

## Core Joins

| Key | Sources joined | Notes |
| --- | --- | --- |
| `round_id` | API reset/motherlode, Round.id, Board.round_id, DeployEvent.round_id | Primary round dimension. |
| `authority` | Miner.authority, Automation.authority, DeployEvent.authority, ClaimEvent.authority, Stake.authority | Wallet identity. Treat usernames/profile photos as non-canonical enrichments. |
| `program_id` + `signature` | API tuple signature, Solana transaction, decoded event | Canonical transaction lineage. |
| `slot` / `ts` | Round start/end slots, transaction blockTime, API event timestamp | Use slots for chain ordering and timestamps for UI time series. |
| `mint` | ORE mint, stORE mint, market providers, token accounts | Normalize token amount scales by mint decimals. |
| `provider` | Market screeners/oracles | Preserve provider lineage before comparing or averaging. |

## Validation Rules

- API `ResetEvent` rows should have a matching on-chain transaction signature and round ID.
- `sum(Round.deployed[0..24])` should match `total_deployed` after unit conversion and timing alignment.
- `winning_square` should equal `Round.winning_square(rng)` from source logic when `slot_hash` is available.
- Motherlode hit rows should satisfy `motherlode > 0` and `rng.reverse_bits() % 625 == 0` in the round logic.
- Market dashboard numbers must preserve provider name and timestamp.
