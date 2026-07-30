-- Production SQL Query aligned with Power BI Data Model
WITH Campaign_Aggregates AS (
    SELECT 
        p.`Campaign Name`,
        p.Region,
        p.Industry,
        SUM(p.Clicks) AS total_clicks,
        SUM(p.Conversions) AS total_conversions,
        SUM(p.Impressions) AS total_impressions,
        SUM(p.Spend) AS total_spend,
        SUM(p.Revenue) AS total_revenue
    FROM `marketing campaign performance` p
    GROUP BY p.`Campaign Name`, p.Region, p.Industry
)
SELECT 
    `Campaign Name`,
    Region,
    Industry,
    total_spend,
    total_revenue,
    -- Calculate Average ROI & ROAS
    ROUND((total_revenue - total_spend) / NULLIF(total_spend, 0), 2) AS calculated_roi,
    ROUND(total_revenue / NULLIF(total_spend, 0), 2) AS roas,
    -- Click-Through Rate (CTR %)
    ROUND((total_clicks / NULLIF(total_impressions, 0)) * 100, 2) AS ctr_pct,
    -- Conversion Rate %
    ROUND((total_conversions / NULLIF(total_clicks, 0)) * 100, 2) AS conversion_rate_pct,
    -- Customer Acquisition Cost (CAC)
    ROUND(total_spend / NULLIF(total_conversions, 0), 2) AS cac
FROM Campaign_Aggregates
ORDER BY total_revenue DESC;