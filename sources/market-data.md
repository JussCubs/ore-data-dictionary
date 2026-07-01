# Market Data Sources

ORE Discord history repeatedly mentioned market-source discrepancies, especially liquidity/price differences across Jupiter, Birdeye, DexScreener, and Pyth. Treat market data as provider-specific observations, not as one canonical truth.

| Provider | URL | Useful fields | Cadence | Limitations |
| --- | --- | --- | --- | --- |
| DexScreener | https://dexscreener.com/solana/ggadtfbqdgjozz3fp7zrtofgwnrs4e6mczmmd5ni1mxj | Pair price, liquidity, volume, FDV/market-cap display, pool metadata. | Seconds/minutes. | Pool selection and token metadata can lag migrations. |
| CoinGecko | https://www.coingecko.com/en/coins/ore | Price, market cap, volume, historical charts. | Provider dependent. | Off-chain market aggregate; not a protocol source. |
| CoinMarketCap | https://coinmarketcap.com/currencies/ore-new/ | Price, market cap, volume, token profile. | Provider dependent. | Token pages may lag metadata changes. |
| Jupiter | https://jup.ag/tokens/oreoU2P8bN6jkk3jbaiVxYnG1dCXcYxwhwyK9jSybcp | Routing price, token metadata, liquidity routes. | Near realtime. | Discord noted Jupiter/partner wallets can take time to reflect migrations. |
| Birdeye | https://birdeye.so | Token price, liquidity, trending/search, API-backed market data. | Provider dependent. | Discord mentioned differing liquidity/search behavior. |
| Pyth | https://pyth.network | Oracle price feed observations if ORE feed is available/used. | Oracle update cadence. | Discord questioned ORE price behavior; inspect feed metadata before use. |
| Solscan | https://solscan.io/token/oreoU2P8bN6jkk3jbaiVxYnG1dCXcYxwhwyK9jSybcp | Holders, token supply, token accounts, transactions. | Indexer dependent. | Explorer parsers can lag custom program migrations. |

## Suggested Normalization

- Store raw provider rows in `market_observations`.
- Include `provider`, `observed_at`, `base_mint`, `quote_mint`, `price_usd`, `liquidity_usd`, `volume_24h_usd`, `source_url`.
- Never blend provider prices without preserving provider lineage.
