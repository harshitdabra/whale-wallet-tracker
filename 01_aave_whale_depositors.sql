SELECT
    onBehalfOf AS wallet,
    COUNT(DISTINCT reserve) AS tokens_deposited,
    COUNT(*) AS deposit_txns,
    SUM(CAST(amount AS DOUBLE) / 1e18) AS total_deposited_raw,
    MIN(evt_block_time) AS first_seen,
    MAX(evt_block_time) AS last_seen
FROM aave_v2_ethereum.LendingPool_evt_Deposit
WHERE evt_block_time >= NOW() - INTERVAL '365' DAY
GROUP BY 1
ORDER BY deposit_txns DESC
LIMIT 50
