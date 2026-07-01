# On-Chain Programs

Program/account layouts are sourced from `regolith-labs` repositories cloned on 2026-07-01. Use the IDL and Rust state files together: IDL for broad client generation, Rust for comments, PDA seeds, constants, and fields that may not be reflected in older IDL snapshots.

| Program | Program ID | Repo | IDL path |
| --- | --- | --- | --- |
| ORE mining | oreV3EG1i9BEgiAJ8b177Z2S2rMarzak4NMv1kULvWv | https://github.com/regolith-labs/ore | ore/api/idl.json |
| Entropy RNG | 3jSkUuYBoJzQPMEzTvkDFXCZUBksPamrVhrnHR9igu2X | https://github.com/regolith-labs/entropy | entropy/api/idl.json |
| ORE mint authority | mintzxW6Kckmeyh1h6Zfdj9QcYgCzhPSGiC8ChZ6fCx | https://github.com/regolith-labs/ore-mint | ore-mint/api/idl.json |
| ORE staking | stakecNP3FpiExZPCgZfqRgumVzi6dNqnfrjwXyTgeH | https://github.com/regolith-labs/ore-stake | ore-stake/api/idl.json |
| stORE liquid staking | storeD7bEkywTTMrje19WRoyrkEhbhrvyjVnLxWih6a | https://github.com/regolith-labs/ore-lst | ore-lst/api/idl.json |
| ORE boost incentives | BoostzzkNfCA9D1qNuN5xZxB5ErbK4zQuBeTHGDpXT1 | https://github.com/regolith-labs/ore-boost | ore-boost/api/idl.json |
| ORE burn/promo | 7jtmQG5Xdtaghfw5joCWAV8PKfvXBCMVhs5K9zsjqEj9 | https://github.com/regolith-labs/ore-burn | ore-burn/api/idl.json |
| ORE pool reference implementation | poo1sKMYsZtDDS7og73L68etJQYyn6KXhXTLz1hizJc | https://github.com/regolith-labs/ore-pool | ore-pool/api/idl.json |

## Primary Pull Methods

| Need | RPC/indexer method | Notes |
| --- | --- | --- |
| Current singleton state | `getAccountInfo` for Board, Config, Treasury, Stake Treasury, LST Vault | Decode binary data using the matching IDL/Rust struct. |
| All active miners/automation accounts | `getProgramAccounts` on ORE program with account discriminator/data-size filters | Use paid/archive RPC or Helius for large scans. |
| Recent rounds | Derive `round_pda(round_id)` or scan Round accounts | Round accounts can be closed after expiry; archive reset events for history. |
| Historical events | `getSignaturesForAddress(program_id)` plus `getTransaction` logs, or Helius raw webhooks | Decode `ResetEvent`, `DeployEvent`, `ClaimEvent`, etc. from program logs. |
| Realtime state | WebSocket `accountSubscribe` and `logsSubscribe` | Good for dashboards; still persist final canonical rows after confirmation. |
| Market/token balances | SPL token accounts, mint supply, DEX/indexer APIs | Token mint is `oreoU2P8bN6jkk3jbaiVxYnG1dCXcYxwhwyK9jSybcp`. |

## ORE Mining Accounts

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

## Core Constants and Singleton Addresses

| Name | Value | Source | Notes |
| --- | --- | --- | --- |
| ORE token mint | `oreoU2P8bN6jkk3jbaiVxYnG1dCXcYxwhwyK9jSybcp` | `ore/api/src/consts.rs` | ORE SPL mint. Decimals: 11. |
| stORE mint | `storenSbvkfzircixnaosc5CbzNZVrHJ6S3EKrS1yqR` | `ore-lst/api/src/consts.rs` | Liquid staking token mint. |
| Board PDA address | `BrcSxdp1nXFzou1YyDnQJcPNBNHgoypZmTsyKBSLLXzi` | `ore/api/src/consts.rs` | Singleton Board account. |
| Treasury PDA address | `45db2FSR4mcXdSVVZbKbwojU6uYDpMyhpEi7cC8nHaWG` | `ore/api/src/consts.rs` | Singleton Treasury account and ORE mint authority path. |
| Config PDA address | `9c9X7aDRAF41faiDs94ELjT19UrGnn72wBW9hPsS4Awy` | `ore/api/src/consts.rs` | Singleton Config account. |
| Entropy var address | `BWCaDY96Xe4WkFq1M7UiCCRcChsJ3p51L5KrGzhxgm2E` | `ore/api/src/consts.rs` | ORE round randomness source account. |
| SOL mint | `So11111111111111111111111111111111111111112` | `ore/api/src/consts.rs` | Wrapped SOL mint. |
| Round slots | `150` | `ore/api/src/consts.rs` | Approximate one-minute round length in source constants. |
| Intermission slots | `35` | `ore/api/src/consts.rs` | Breather between rounds. |
| Checkpoint fee | `10000` lamports | `ore/api/src/consts.rs` | Bot checkpoint fee. |
| Admin fee | `100` bps | `ore/api/src/consts.rs` | 1 percent admin fee. |

## Rust-Only Notes to Check Against IDL

The current Rust `Automation` struct includes fields that may not appear in some IDL snapshots:

| Field | Type/units | Meaning |
| --- | --- | --- |
| total_sol_spent | u64 lamports | Total SOL spent/lost to fees by the automation. |
| total_ore_earned | u64 ORE grams | Total ORE earned by the automation. |
| conditions.max_production_cost | u64 lamports per ORE | Blocks deploys when production cost EMA exceeds this value. |
| conditions.min_motherlode | u64 ORE grams | Blocks deploys when motherlode is below this value. |
| conditions.max_motherlode | u64 ORE grams | Blocks deploys when motherlode exceeds this value. |

## ORE Mining Events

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
