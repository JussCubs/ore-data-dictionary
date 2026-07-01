# On-Chain Indexing Playbook

## Backfill

1. Clone and pin the relevant `regolith-labs` repos.
2. Store IDLs from `api/idl.json` for every indexed program.
3. Use `getSignaturesForAddress` for each program ID.
4. Fetch transactions with `getTransaction` using `jsonParsed` or base64 plus logs.
5. Decode program logs/events from `api/src/event.rs`.
6. For open account state, use `getProgramAccounts` filters for account discriminator and data size.
7. Reconcile API event rows by transaction signature and round ID.

## Realtime

- Subscribe to ORE program logs for new reset/deploy/claim/bury/liquidity events.
- Subscribe to Board and Treasury account changes for live dashboard values.
- Use Helius raw webhooks if self-hosting WebSocket infrastructure is not desired.
- Write every event idempotently with `(program_id, signature, instruction_index, event_type)` keys.

## Account Closure Risk

Round accounts include an expiry/close field. If you need historical round arrays (`deployed`, `mass`, `count`, `rewards`), archive them before closure or reconstruct from events/transactions.

## Privacy

Wallet addresses are public chain data, but Discord usernames, product usernames, and app-user emails are not the same thing. Keep identity joins private unless the user made the mapping public or gave consent.
