# GitHub Repositories

Official source org: https://github.com/regolith-labs

| Repo | Purpose | URL | Primary data dictionary files |
| --- | --- | --- | --- |
| ore | Core mining protocol and API crate. | https://github.com/regolith-labs/ore | `api/idl.json`, `api/src/state/*.rs`, `api/src/event.rs`, `api/src/consts.rs` |
| entropy | Commit-reveal randomness used by ORE. | https://github.com/regolith-labs/entropy | `api/idl.json`, `api/src/state/var.rs`, `README.md` |
| ore-mint | Mint authority and emission guardrails. | https://github.com/regolith-labs/ore-mint | `api/idl.json`, `api/src/consts.rs`, `api/src/state/authority.rs` |
| ore-stake | Native staking protocol. | https://github.com/regolith-labs/ore-stake | `api/idl.json`, `api/src/state/*.rs`, `api/src/event.rs` |
| ore-lst | stORE liquid staking token. | https://github.com/regolith-labs/ore-lst | `api/idl.json`, `api/src/state/vault.rs` |
| ore-boost | Liquidity/incentive staking boosts. | https://github.com/regolith-labs/ore-boost | `api/idl.json`, `api/src/state/*.rs` |
| ore-cli | Quantum-safe wallet and command line tools. | https://github.com/regolith-labs/ore-cli | `README.md`, command modules |
| ore-app | Deprecated web/desktop app code. | https://github.com/regolith-labs/ore-app | Useful for historical UI/client logic only. |
| ore-pool | Deprecated/reference pool infrastructure. | https://github.com/regolith-labs/ore-pool | Server/admin/types, Helius webhook notes. |
| drillx | Mining/hash primitive. | https://github.com/regolith-labs/drillx | Hashing crates and program. |
| steel | Solana program framework used by ORE repos. | https://github.com/regolith-labs/steel | Account/event macros and decoding helpers. |

## Versioning Guidance

- Pin parser jobs to a Git commit SHA, not just `master`.
- Store the IDL JSON alongside indexed rows so historical decoders remain reproducible.
- Watch for migrations: Discord announcements and GitHub commits showed account migrations and IDL updates around June 2026.
