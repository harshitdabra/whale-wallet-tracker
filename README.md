# whale-wallet-tracker

Dune Analytics queries tracking large wallets on Aave and Uniswap — deposit behavior, swap volume, cross-protocol activity, and daily movement patterns.

Live dashboard: https://dune.com/harshit_dabra/whale-wallet-tracker

## Queries

**01_aave_whale_depositors.sql** — top 50 wallets by Aave V2 deposit count over the past year. Pulls `onBehalfOf`, deposit count, tokens used, and first/last activity.

**02_uniswap_whale_swappers.sql** — top 50 wallets by total USD volume on Uniswap (Ethereum), 90-day window, trades above $10k only.

**03_wallet_clustering.sql** — wallets active on both Aave and Uniswap, labeled by activity tier (Hyper Active / High Frequency / Regular / Occasional).

**04_daily_whale_activity.sql** — daily aggregate of unique whale wallets and total volume for Uniswap trades over $100k.

## Tables used

- `aave_v2_ethereum.LendingPool_evt_Deposit`
- `dex.trades` (Dune spellbook)

## Numbers

- Aave query: 365-day window, min 5 deposits
- Uniswap query: 90-day window, trades >$10k, min 5 swaps
- Clustering: inner join on both protocols
- Daily timeline: trades >$100k only

## Running locally

Paste any query into the Dune editor, hit run. No parameters needed.
