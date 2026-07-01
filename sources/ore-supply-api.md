# ORE Supply API

Base URL: `https://api.ore.supply`

Observed public endpoints on 2026-07-01:

| Endpoint | Status | Shape | Primary data | Cadence/freshness | Timeline/history | Limitations |
| --- | --- | --- | --- | --- | --- | --- |
| `/events/reset?page=N` | 200 | `[[signature_bytes, event], ...]` | Recent round reset events. | Round/event driven. | Paginated. Archive pages for durable history. | No public schema version header observed. |
| `/events/motherlode?page=N` | 200 | `[[signature_bytes, event], ...]` | Motherlode-hit subset of reset events. | Event driven. | Paginated. | Best public source for ML-hit history, still cross-check on-chain for canonical work. |
| `/events/buyback?page=N` | 200 | `[[signature_bytes, event], ...]` | Buy-and-bury/buyback events. | Event driven. | Paginated. | Uses ORE grams and lamports; convert before charting. |
| `/events/buywall?page=N` | 200 | `[[signature_bytes, event], ...]` | Buywall/bury-like event feed. | Event driven. | Paginated. | Same field shape as buyback in current sample. |
| `/events/liq?page=N` | 200 | `[[signature_bytes, event], ...]` | Liquidity/SOL transfer events. | Event driven. | Paginated. | Recipient and SOL amount only in observed schema. |
| `/stats/top-miners-lifetime-deployed-sol?page=N` | 200 | `[{authority, amount, username, profile_picture_url}, ...]` | Leaderboard by lifetime SOL deployed. | Dashboard/stat refresh. | Paginated. | Username/photo are API enrichments, not canonical chain identity. |
| `/stats/buried-7d` | 200 | `integer` | 7-day buried ORE metric. | Dashboard/stat refresh. | Rolling 7-day window. | Unit is integer ORE grams unless confirmed otherwise from app code. |
| `/stats/protocol-rev-7d` | 200 | `integer` | 7-day protocol revenue metric. | Dashboard/stat refresh. | Rolling 7-day window. | Unit must be confirmed before financial use. |
| `/chat/history?limit=N` | 200 | `{messages, has_more, oldest_id}` | Public ORE app chat history. | Near realtime. | Cursor via oldest_id/before-style pagination. | Do not mirror raw user chat into public analytics without a clear reason. |
| `/events/deploys?page=N` | 404 on inventory date | n/a | Previously observed deploy feed. | n/a | n/a | Treat as stale/changed until rediscovered. |

## Event Field Dictionary

| Field | Type/units | Where found | Notes |
| --- | --- | --- | --- |
| signature_bytes | u8[64] | First tuple item from event endpoint | Base58 encode as a Solana transaction signature if needed. |
| disc | u64 | Event discriminator | 0 reset, 1 bury/buyback, 3 liquidity, etc. Confirm from source event enum. |
| round_id | u64 | reset/motherlode | Join to Round.id, Board.round_id, DeployEvent.round_id. |
| start_slot | u64 | reset/motherlode | Solana slot where next round starts. |
| end_slot | u64 | reset/motherlode | Solana slot where next round ends. |
| winning_square | u64 | reset/motherlode | 0-24 board tile. |
| top_miner | pubkey string | reset/motherlode | Winning/top miner wallet. |
| num_winners | u64 | reset/motherlode | Count of miners on winning square. |
| motherlode | u64 ORE grams | reset/motherlode | Divide by 1e11 for ORE. Greater than 0 means motherlode hit. |
| total_deployed | u64 lamports | reset/motherlode | Total SOL prospected. Divide by 1e9 for SOL. |
| total_vaulted | u64 lamports | reset/motherlode | Protocol/vault SOL. Divide by 1e9. |
| total_winnings | u64 lamports | reset/motherlode | SOL returned/won by miners. Divide by 1e9. |
| total_minted | u64 ORE grams | reset/motherlode | Round ORE minted. Divide by 1e11. |
| ts | i64 unix seconds | all events | Event timestamp. |
| rng | u64 | reset/motherlode | Round random output after entropy sampling. |
| deployed_winning_square | u64 lamports | reset/motherlode | SOL deployed on winning tile. |
| top_miner_username | string nullable | API enrichment | Convenience profile name; not on-chain canonical. |
| top_miner_profile_photo | url nullable | API enrichment | Do not mirror private/profile images in public datasets. |
| ore_buried | u64 ORE grams | buyback/buywall | ORE removed/buried by buyback flow. |
| ore_shared | u64 ORE grams | buyback/buywall | ORE shared with stakers/holders. |
| sol_amount | u64 lamports | buyback/liq | SOL used for swap/liquidity. |
| new_circulating_supply | u64 ORE grams | buyback/buywall | Post-event circulating supply estimate. |
| recipient | pubkey string | liq | Liquidity recipient. |
| authority | pubkey string | top miners/chat/miner joins | Wallet authority. Avoid publishing identity mappings unless public. |
| amount | u64 mixed units | top miners | Top miner stat amount; endpoint-specific unit. Confirm before aggregation. |

## Aggregations

- `motherlode_hit = motherlode > 0`.
- `motherlode_ore = motherlode / 1e11`.
- `total_deployed_sol = total_deployed / 1e9`.
- `total_vaulted_sol = total_vaulted / 1e9`.
- `total_minted_ore = total_minted / 1e11`.
- `production_cost_sol_per_ore = total_vaulted_sol / total_minted_ore` when `total_minted_ore > 0`.
- `winning_square_share = deployed_winning_square / total_deployed` when `total_deployed > 0`.
- Convert the first tuple item (`signature_bytes`) to a Solana signature when joining to transactions.

## Joins

- `round_id` joins ORE API events to on-chain `Round.id`, `Board.round_id`, `DeployEvent.round_id`, and miner round snapshots.
- `top_miner` joins to on-chain `Miner.authority`, leaderboard `authority`, transaction signers, and optional profile username enrichments.
- `ts` is an API/event timestamp. Use Solana transaction `blockTime` and `slot` for canonical chain ordering.
