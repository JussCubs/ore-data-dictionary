# ORE Program Fields

Source:

- Repo: https://github.com/regolith-labs/ore
- Program ID: `oreV3EG1i9BEgiAJ8b177Z2S2rMarzak4NMv1kULvWv`
- IDL: `api/idl.json`
- Account structs: `api/src/state/*.rs`
- Event structs: `api/src/event.rs`

## Accounts

### Automation

| Field | Type | Source path | Notes |
| --- | --- | --- | --- |
| amount | u64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| authority | publicKey | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| balance | u64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| executor | publicKey | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| fee | u64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| strategy | u64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| mask | u64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| reload | u64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |

### Board

| Field | Type | Source path | Notes |
| --- | --- | --- | --- |
| round_id | u64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| start_slot | u64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| end_slot | u64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| production_cost_ema | u64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |

### Config

| Field | Type | Source path | Notes |
| --- | --- | --- | --- |
| admin | AdminConfig | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| protocol | ProtocolConfig | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |

### Miner

| Field | Type | Source path | Notes |
| --- | --- | --- | --- |
| authority | publicKey | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| auto_return | u64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| checkpoint_id | u64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| checkpoint_fee | u64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| deployed | u64[25] | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| mass | u64[25] | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| cumulative | u64[25] | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| round_id | u64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| rewards_factor | Numeric | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| rewards_sol | u64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| refined_ore | u64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| rewards_ore | u64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| last_claim_ore_at | i64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| last_claim_sol_at | i64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| lifetime_rewards_ore | u64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| lifetime_deployed | u64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| lifetime_rewards_sol | u64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |

### Round

| Field | Type | Source path | Notes |
| --- | --- | --- | --- |
| id | u64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| deployed | u64[25] | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| mass | u64[25] | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| count | u64[25] | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| slot_hash | u8[32] | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| expires_at | u64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| motherlode | u64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| rent_payer | publicKey | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| rewards | u64[25] | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| total_vaulted | u64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| total_winnings | u64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| total_miners | u64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| top_miner | publicKey | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |

### Treasury

| Field | Type | Source path | Notes |
| --- | --- | --- | --- |
| motherlode | u64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| miner_rewards_factor | Numeric | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| total_refined | u64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| total_unclaimed | u64 | ore/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |

## Automation Fields Present in Rust Source

Some generated IDL snapshots can lag the Rust struct. Check `ore/api/src/state/automation.rs` for these additional automation analytics fields before writing decoders:

| Field | Type/units | Meaning |
| --- | --- | --- |
| total_sol_spent | u64 lamports | Total SOL spent/lost to fees by the automation. |
| total_ore_earned | u64 ORE grams | Total ORE earned by the automation. |
| conditions.max_production_cost | u64 lamports per ORE | Production-cost ceiling for conditional automation. |
| conditions.min_motherlode | u64 ORE grams | Minimum motherlode threshold. |
| conditions.max_motherlode | u64 ORE grams | Maximum motherlode threshold. |

## Events

### ResetEvent

| Field | Type | Source path | Notes |
| --- | --- | --- | --- |
| disc | u64 | ore/api/src/event.rs | Program log/event field. |
| round_id | u64 | ore/api/src/event.rs | Program log/event field. |
| start_slot | u64 | ore/api/src/event.rs | Program log/event field. |
| end_slot | u64 | ore/api/src/event.rs | Program log/event field. |
| winning_square | u64 | ore/api/src/event.rs | Program log/event field. |
| top_miner | publicKey | ore/api/src/event.rs | Program log/event field. |
| num_winners | u64 | ore/api/src/event.rs | Program log/event field. |
| motherlode | u64 | ore/api/src/event.rs | Program log/event field. |
| total_deployed | u64 | ore/api/src/event.rs | Program log/event field. |
| total_vaulted | u64 | ore/api/src/event.rs | Program log/event field. |
| total_winnings | u64 | ore/api/src/event.rs | Program log/event field. |
| total_minted | u64 | ore/api/src/event.rs | Program log/event field. |
| ts | i64 | ore/api/src/event.rs | Program log/event field. |
| rng | u64 | ore/api/src/event.rs | Program log/event field. |
| deployed_winning_square | u64 | ore/api/src/event.rs | Program log/event field. |

### BuryEvent

| Field | Type | Source path | Notes |
| --- | --- | --- | --- |
| disc | u64 | ore/api/src/event.rs | Program log/event field. |
| ore_buried | u64 | ore/api/src/event.rs | Program log/event field. |
| ore_shared | u64 | ore/api/src/event.rs | Program log/event field. |
| sol_amount | u64 | ore/api/src/event.rs | Program log/event field. |
| new_circulating_supply | u64 | ore/api/src/event.rs | Program log/event field. |
| ts | i64 | ore/api/src/event.rs | Program log/event field. |

### DeployEvent

| Field | Type | Source path | Notes |
| --- | --- | --- | --- |
| disc | u64 | ore/api/src/event.rs | Program log/event field. |
| authority | publicKey | ore/api/src/event.rs | Program log/event field. |
| amount | u64 | ore/api/src/event.rs | Program log/event field. |
| mask | u64 | ore/api/src/event.rs | Program log/event field. |
| round_id | u64 | ore/api/src/event.rs | Program log/event field. |
| signer | publicKey | ore/api/src/event.rs | Program log/event field. |
| strategy | u64 | ore/api/src/event.rs | Program log/event field. |
| total_squares | u64 | ore/api/src/event.rs | Program log/event field. |
| ts | i64 | ore/api/src/event.rs | Program log/event field. |

### LiqEvent

| Field | Type | Source path | Notes |
| --- | --- | --- | --- |
| disc | u64 | ore/api/src/event.rs | Program log/event field. |
| sol_amount | u64 | ore/api/src/event.rs | Program log/event field. |
| recipient | publicKey | ore/api/src/event.rs | Program log/event field. |
| ts | i64 | ore/api/src/event.rs | Program log/event field. |

### ClaimEvent

| Field | Type | Source path | Notes |
| --- | --- | --- | --- |
| disc | u64 | ore/api/src/event.rs | Program log/event field. |
| authority | publicKey | ore/api/src/event.rs | Program log/event field. |
| amount | u64 | ore/api/src/event.rs | Program log/event field. |
| claim_type | u64 | ore/api/src/event.rs | Program log/event field. |
| ts | i64 | ore/api/src/event.rs | Program log/event field. |
