-- MIS 500 midterm: SQL used in the notebook (SQLite)

-- Q1. Which income groups were asked the online-activity questions in 2024?
SELECT COALESCE(incomegroupwb24,'(aggregate row)') AS income_group,
       COUNT(*) AS n_rows,
       SUM(con30f IS NOT NULL) AS with_online_earning
FROM findex WHERE year = 2024 AND grp = 'all'
GROUP BY incomegroupwb24 ORDER BY with_online_earning DESC;

-- Q2. Integrated analysis table: survey + GDP + population, economies only
CREATE VIEW IF NOT EXISTS analysis AS
SELECT f.*, g.gdp_usd / p.population AS gdp_pc
FROM findex f
LEFT JOIN gdp g        ON g.codewb = f.codewb AND g.year = f.year
LEFT JOIN population p ON p.codewb = f.codewb AND p.year = f.year
WHERE f.regionwb24_hi IS NOT NULL;          -- drops regional / income aggregates

-- Q3. Cross-section used in every model
SELECT * FROM analysis
WHERE year = 2024 AND grp = 'all' AND con30f IS NOT NULL
ORDER BY codewb;

-- Q4. How Cambodians who sell farm products are paid, by wave
SELECT year, ROUND(100*fin42,1) AS received_farm_payment_pct,
       ROUND(100*fin42_acc,1) AS into_account_pct,
       ROUND(100*fin42_acc/fin42,1) AS account_share_of_sellers_pct,
       ROUND(100*merchant_pay,1) AS digital_merchant_payment_pct
FROM findex WHERE codewb='KHM' AND grp='all' AND fin42 IS NOT NULL ORDER BY year;

-- Q5. Economies that turn online learning into online earning least often
SELECT countrynewwb AS economy, ROUND(100*con30e,1) AS learn_pct, ROUND(100*con30f,1) AS earn_pct,
       ROUND(con30f/con30e,3) AS conversion
FROM analysis WHERE year=2024 AND grp='all' AND con30f IS NOT NULL
ORDER BY conversion LIMIT 6;
