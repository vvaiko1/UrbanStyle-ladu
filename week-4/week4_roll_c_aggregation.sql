
-- NÄDAL 4 – ROLL C: INVENTUURISTATISTIKA
-- Tootekategooriate, hindade ja müügikoguste analüüs

-- SAMM 1: Tootekategooriate ülevaade
SELECT
    p.category,
    COUNT(DISTINCT p.product_id) AS tooteid,
    ROUND(AVG(p.retail_price), 2) AS keskmine_hind,
    MIN(p.retail_price) AS min_hind,
    MAX(p.retail_price) AS max_hind
FROM products p
GROUP BY p.category
ORDER BY tooteid DESC;


-- SAMM 2: Müüdud kogused kategooriate kaupa
SELECT
    p.category,
    SUM(s.quantity) AS muudud_uhikud,
    COUNT(DISTINCT p.product_id) AS muugiga_tooteid,
    ROUND(
        SUM(s.quantity)::numeric / COUNT(DISTINCT p.product_id),
        2
    ) AS keskmine_muudud_toote_kohta
FROM products p
JOIN sales s ON p.product_id = s.product_id
GROUP BY p.category
HAVING SUM(s.quantity) > 500
ORDER BY muudud_uhikud DESC;


-- SAMM 3: Toodete järjestamine kategooria sees
SELECT
    p.product_name,
    p.category,
    p.retail_price,
    ROW_NUMBER() OVER (
        PARTITION BY p.category
        ORDER BY p.retail_price DESC
    ) AS koht_kategoorias
FROM products p;


-- SAMM 3A: Iga kategooria kolm kõige kallimat toodet
WITH toodete_jark AS (
    SELECT
        p.product_id,
        p.product_name,
        p.category,
        p.retail_price,
        ROW_NUMBER() OVER (
            PARTITION BY p.category
            ORDER BY p.retail_price DESC
        ) AS koht_kategoorias
    FROM products p
)
SELECT
    product_name,
    category,
    retail_price,
    koht_kategoorias
FROM toodete_jark
WHERE koht_kategoorias <= 3
ORDER BY category, koht_kategoorias;


-- SAMM 3B: TOP 3 toodete müügikogused
WITH top_tooted AS (
    SELECT
        p.product_id,
        p.product_name,
        p.category,
        p.retail_price,
        ROW_NUMBER() OVER (
            PARTITION BY p.category
            ORDER BY p.retail_price DESC
        ) AS koht_kategoorias
    FROM products p
),
toote_muuk AS (
    SELECT
        product_id,
        SUM(quantity) AS muudud_uhikud
    FROM sales
    GROUP BY product_id
)
SELECT
    t.category,
    t.product_name,
    t.retail_price,
    COALESCE(m.muudud_uhikud, 0) AS muudud_uhikud,
    t.koht_kategoorias
FROM top_tooted t
LEFT JOIN toote_muuk m ON t.product_id = m.product_id
WHERE t.koht_kategoorias <= 3
ORDER BY t.category, t.koht_kategoorias;
