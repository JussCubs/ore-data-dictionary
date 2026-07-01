# Staking, LST, Boost, Mint, and Entropy Fields

## ORE Stake

Program ID: `stakecNP3FpiExZPCgZfqRgumVzi6dNqnfrjwXyTgeH`

### Stake

| Field | Type | Source path | Notes |
| --- | --- | --- | --- |
| authority | publicKey | ore-stake/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| balance | u64 | ore-stake/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| compound_fee | u64 | ore-stake/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| compound_fee_reserve | u64 | ore-stake/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| last_claim_at | i64 | ore-stake/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| last_deposit_at | i64 | ore-stake/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| last_withdraw_at | i64 | ore-stake/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| rewards_factor | Numeric | ore-stake/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| rewards | u64 | ore-stake/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| lifetime_rewards | u64 | ore-stake/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |

### Treasury

| Field | Type | Source path | Notes |
| --- | --- | --- | --- |
| rewards_factor | Numeric | ore-stake/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| total_staked | u64 | ore-stake/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |

### Vesting

| Field | Type | Source path | Notes |
| --- | --- | --- | --- |
| initial_amount | u64 | ore-stake/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| vested_amount | u64 | ore-stake/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| start_time | i64 | ore-stake/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |

### Stake Events

### ClaimEvent

| Field | Type | Source path | Notes |
| --- | --- | --- | --- |
| disc | u64 | ore-stake/api/src/event.rs | Program log/event field. |
| authority | publicKey | ore-stake/api/src/event.rs | Program log/event field. |
| amount | u64 | ore-stake/api/src/event.rs | Program log/event field. |
| ts | i64 | ore-stake/api/src/event.rs | Program log/event field. |

### DepositEvent

| Field | Type | Source path | Notes |
| --- | --- | --- | --- |
| disc | u64 | ore-stake/api/src/event.rs | Program log/event field. |
| authority | publicKey | ore-stake/api/src/event.rs | Program log/event field. |
| amount | u64 | ore-stake/api/src/event.rs | Program log/event field. |
| ts | i64 | ore-stake/api/src/event.rs | Program log/event field. |

### DistributeEvent

| Field | Type | Source path | Notes |
| --- | --- | --- | --- |
| disc | u64 | ore-stake/api/src/event.rs | Program log/event field. |
| amount | u64 | ore-stake/api/src/event.rs | Program log/event field. |
| total_staked | u64 | ore-stake/api/src/event.rs | Program log/event field. |
| ts | i64 | ore-stake/api/src/event.rs | Program log/event field. |

### WithdrawEvent

| Field | Type | Source path | Notes |
| --- | --- | --- | --- |
| disc | u64 | ore-stake/api/src/event.rs | Program log/event field. |
| authority | publicKey | ore-stake/api/src/event.rs | Program log/event field. |
| amount | u64 | ore-stake/api/src/event.rs | Program log/event field. |
| ts | i64 | ore-stake/api/src/event.rs | Program log/event field. |

### CompoundEvent

| Field | Type | Source path | Notes |
| --- | --- | --- | --- |
| disc | u64 | ore-stake/api/src/event.rs | Program log/event field. |
| authority | publicKey | ore-stake/api/src/event.rs | Program log/event field. |
| amount | u64 | ore-stake/api/src/event.rs | Program log/event field. |
| ts | i64 | ore-stake/api/src/event.rs | Program log/event field. |

## ORE LST

Program ID: `storeD7bEkywTTMrje19WRoyrkEhbhrvyjVnLxWih6a`

### Vault

No data fields; PDA authority/state marker.

The `Vault` account is an empty PDA authority marker. stORE exchange rate is derived from staked ORE balance and stORE supply:

- `store_minted = ore_deposit * store_supply / stake_balance`, with 1:1 fallback when either side is zero.
- `ore_redeemed = store_burned * stake_balance / store_supply`, with 1:1 fallback when either side is zero.

## ORE Boost

Program ID: `BoostzzkNfCA9D1qNuN5xZxB5ErbK4zQuBeTHGDpXT1`

### Boost

| Field | Type | Source path | Notes |
| --- | --- | --- | --- |
| expiresAt | i64 | ore-boost/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| mint | publicKey | ore-boost/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| weight | u64 | ore-boost/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| lastRewardsFactor | u128 | ore-boost/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| rewardsFactor | u128 | ore-boost/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| totalDeposits | u64 | ore-boost/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| totalStakers | u64 | ore-boost/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| withdrawFee | u64 | ore-boost/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |

### Config

| Field | Type | Source path | Notes |
| --- | --- | --- | --- |
| admin | publicKey | ore-boost/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| boosts | publicKey[256] | ore-boost/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| len | u8 | ore-boost/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| rewardsFactor | u128 | ore-boost/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| takeRate | u64 | ore-boost/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| totalWeight | u64 | ore-boost/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |

### Stake

| Field | Type | Source path | Notes |
| --- | --- | --- | --- |
| authority | publicKey | ore-boost/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| balance | u64 | ore-boost/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| boost | publicKey | ore-boost/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| lastClaimAt | i64 | ore-boost/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| lastDepositAt | i64 | ore-boost/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| lastWithdrawAt | i64 | ore-boost/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| lastRewardsFactor | u128 | ore-boost/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| rewards | u64 | ore-boost/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| _buffer | u8[1024] | ore-boost/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |

## ORE Mint

Program ID: `mintzxW6Kckmeyh1h6Zfdj9QcYgCzhPSGiC8ChZ6fCx`

### Authority

| Field | Type | Source path | Notes |
| --- | --- | --- | --- |
| last_mint_at | u64 | ore-mint/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |

## Entropy

Program ID: `3jSkUuYBoJzQPMEzTvkDFXCZUBksPamrVhrnHR9igu2X`

### Var

| Field | Type | Source path | Notes |
| --- | --- | --- | --- |
| authority | publicKey | entropy/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| id | u64 | entropy/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| provider | publicKey | entropy/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| commit | u8[32] | entropy/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| seed | u8[32] | entropy/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| slot_hash | u8[32] | entropy/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| value | u8[32] | entropy/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| samples | u64 | entropy/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| is_auto | u64 | entropy/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| start_at | u64 | entropy/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
| end_at | u64 | entropy/api/idl.json | Raw on-chain account field. Decode with IDL/Rust struct. |
