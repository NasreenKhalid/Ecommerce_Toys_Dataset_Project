select * from website_sessions
SELECT * FROM orders

SELECT COUNT(*) FROM orders
union
SELECT COUNT(*) FROM website_sessions
UNION
SELECT COUNT(*) FROM website_pageviews
UNION
SELECT COUNT(*) FROM products
UNION
SELECT COUNT(*) FROM order_items
UNION
SELECT COUNT(*) FROM order_item_refunds

SELECT MIN(created_at) AS first_date,
		MAX(created_at) AS last_date
        from website_pageviews
UNION ALL
SELECT MIN(created_at) AS first_date,
		MAX(created_at) AS last_date
        from website_sessions
UNION ALL
SELECT MIN(created_at) AS first_date,
		MAX(created_at) AS last_date
        from orders
UNION ALL
SELECT MIN(created_at) AS first_date,
		MAX(created_at) AS last_date
        from order_items
UNION ALL
SELECT MIN(created_at) AS first_date,
		MAX(created_at) AS last_date
        from products
UNION ALL
SELECT MIN(created_at) AS first_date,
		MAX(created_at) AS last_date
        from order_item_refunds


SELECT 'orders' AS table_name, COUNT(*) AS row_count FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'order_item_refunds', COUNT(*) FROM order_item_refunds
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'website_sessions', COUNT(*) FROM website_sessions
UNION ALL
SELECT 'website_pageviews', COUNT(*) FROM website_pageviews;


select count(*) as total_rows,
count(DISTINCT order_id) as unique_ids
from orders
UNION ALL
select count(*) as total_rows,
count(DISTINCT order_item_id) as unique_ids
from order_items
UNION ALL
select count(*) as total_rows,
count(DISTINCT order_item_refund_id) as unique_ids
from order_item_refunds
UNION ALL
select count(*) as total_rows,
count(DISTINCT product_id) as unique_ids
from products
UNION ALL
select count(*) as total_rows,
count(DISTINCT website_pageview_id) as unique_ids
from website_pageviews
UNION ALL
select count(*) as total_rows,
count(DISTINCT website_session_id) as unique_ids
from website_sessions


SELECT
    COUNT(DISTINCT website_session_id) website_session_id
FROM website_pageviews;

select count(*) * 1.0 / count(DISTINCT website_session_id) as avg_pgviews
from website_pageviews

select count(*) as total_pgviews,
count(DISTINCT website_session_id) AS sessions_with_pageviews
FROM website_pageviews;

select * from order_items
select oi.order_id from order_items oi
LEFT JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_id IS NULL

select oi.product_id from order_items oi
left join products p
ON oi.product_id = p.product_id
WHERE p.product_id IS NULL

select orf.order_item_id from order_item_refunds orf
left join order_items oi
on orf.order_item_id = oi.order_item_id
where orf.order_item_id IS NULL

SELECT COUNT(*) AS orphan_records
FROM orders o
LEFT JOIN website_sessions ws
    ON o.website_session_id = ws.website_session_id
WHERE ws.website_session_id IS NULL;

SELECT COUNT(*) AS orphan_records
FROM website_pageviews wp
LEFT JOIN website_sessions ws
    ON wp.website_session_id = ws.website_session_id
WHERE ws.website_session_id IS NULL;







