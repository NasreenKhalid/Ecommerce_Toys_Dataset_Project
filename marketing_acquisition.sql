select * from website_sessions

-- Traffic volume

-- How many sessions are coming from each utm_source?
-- Which source brings the most traffic?
-- What percentage of total sessions does each source represent?


select utm_source, 
count(*) AS total_sessions,
ROUND(count(*) * 100.0 / SUM(COUNT(*))OVER(),2) as pct_sessions
from website_sessions
group by utm_source
ORDER BY total_sessions DESC


select count(*)as total_sessions
from website_sessions

-- "gsearch is clearly driving the most traffic. But how are our campaigns performing?"
-- Find how many sessions came from each campaign.
-- Calculate each campaign's percentage of total sessions.
-- Sort them from highest to lowest.

select utm_campaign, count(*) as campaign_sessions,
ROUND(count(*) * 100.0 / sum(count(*))over(),2) as pct_campaigns
from website_sessions
group by utm_campaign
order by campaign_sessions DESC

 -- Okay, nonbrand is huge. Where is that traffic coming from?" 
-- Break down sessions by both utm_source AND utm_campaign
select utm_source, utm_campaign,
count(*) AS sessions 
from website_sessions
group by utm_source, utm_campaign
ORDER BY sessions DESC

-- FINDING:  gsearch → huge traffic
--  Task 3: Acquisition → Conversion

-- "Traffic volume is useful, but I don't care about traffic for its own 
-- sake. Which acquisition sources actually turn visitors into customers?"
-- Finding out which traffic is actually valuable

SELECT
    ws.utm_source,
    COUNT(*) AS sessions,
    COUNT(DISTINCT o.order_id) AS orders,
    ROUND(
        COUNT(DISTINCT o.order_id) * 100.0 / COUNT(*),
        2
    ) AS conversion_rate
FROM website_sessions ws
LEFT JOIN orders o
    ON ws.website_session_id = o.website_session_id
GROUP BY ws.utm_source
ORDER BY conversion_rate DESC;

-- Above query shows gsearch converts only 6.75% into orders
-- whereas bsearch converts 7.19% traffic into orders

  
SELECT
    ws.utm_campaign,
    COUNT(*) AS sessions,
    COUNT(DISTINCT o.order_id) AS orders,
    ROUND(
        COUNT(DISTINCT o.order_id) * 100.0 / COUNT(*),
        2
    ) AS conversion_rate
FROM website_sessions ws
LEFT JOIN orders o
    ON ws.website_session_id = o.website_session_id
GROUP BY ws.utm_campaign
ORDER BY conversion_rate DESC;

-- FINDING: nonbrand brings the overwhelming majority of traffic, but brand converts better.

--  Task 6 — Device performance

-- "Are mobile visitors behaving differently from desktop visitors?"

SELECT
    ws.device_type,
    COUNT(*) AS sessions,
    COUNT(DISTINCT o.order_id) AS orders,
    ROUND(
        COUNT(DISTINCT o.order_id) * 100.0 / COUNT(*),
        2
    ) AS conversion_rate
FROM website_sessions ws
LEFT JOIN orders o
    ON ws.website_session_id = o.website_session_id
GROUP BY ws.device_type
ORDER BY conversion_rate DESC;
-- FINDINGS:
-- So desktop visitors are converting at roughly 2.75× the rate of mobile visitors.

-- "Mobile traffic represents a substantial portion of sessions, 
-- but mobile conversion is significantly lower than desktop, suggesting a potential mobile UX or checkout issue." 

-- Task 7 — Source × Device

-- "Which acquisition sources perform best on each device?"

SELECT
    ws.utm_source,
    ws.device_type,
    COUNT(*) AS sessions,
    COUNT(DISTINCT o.order_id) AS orders,
    ROUND(
        COUNT(DISTINCT o.order_id) * 100.0 / COUNT(*),
        2
    ) AS conversion_rate
FROM website_sessions ws
LEFT JOIN orders o
    ON ws.website_session_id = o.website_session_id
GROUP BY
    ws.utm_source,
    ws.device_type
ORDER BY
    conversion_rate DESC;
