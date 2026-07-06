# whale-wallet-tracker

Dune Analytics queries for tracking large wallets on Aave and Uniswap: deposit behavior, swap volume, cross protocol activity and daily movement patterns.

Live dashboard: https://dune.com/harshit_dabra/whale-wallet-tracker

## Queries

`01_aave_whale_depositors.sql` finds the top 50 wallets by Aave V2 deposit count over the past year, along with the tokens they used and when they were first and last active. `02_uniswap_whale_swappers.sql` looks at the top 50 wallets by USD volume on Uniswap over a 90 day window, filtering for trades above $10k. `03_wallet_clustering.sql` finds wallets active on both protocols and labels them by activity tier: hyper active, high frequency, regular, or occasional. `04_daily_whale_activity.sql` tracks the daily count of unique whale wallets and total volume for Uniswap trades over $100k.

Built on `aave_v2_ethereum.LendingPool_evt_Deposit` and Dune's `dex.trades` spellbook.

To run it yourself, paste any of the queries into the Dune editor, no parameters needed.
