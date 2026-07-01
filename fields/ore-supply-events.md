# ORE Supply API Event Fields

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

## Timeline Notes

- Reset and motherlode feeds are paginated by `page`.
- The current API returns 12 rows per page for event feeds.
- The API response does not include a public schema version; pin a capture date and validate keys before running scheduled jobs.
- For long-lived analytics, store both the API event row and the transaction signature/slot from chain.
