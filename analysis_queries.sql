SELECT 
    year,
    country,
    spending_usd,
    life_expectancy,
    
    -- 1. Calculate a specific Clinical Efficiency Metric (Years of life achieved per dollar spent)
    ROUND((life_expectancy / spending_usd) * 1000, 2) AS life_years_per_1k_usd,
    
    -- 2. Use conditional logic to segment country healthcare performance profiles
    CASE 
        WHEN life_expectancy >= 80 AND spending_usd <= 5000 THEN 'High Efficiency (Optimal ROI)'
        WHEN life_expectancy >= 80 AND spending_usd > 5000 THEN 'High Spending (Diminishing Returns)'
        WHEN life_expectancy < 80 AND spending_usd > 4000 THEN 'Low Efficiency (High Spend, Low Outcome)'
        ELSE 'Developing / Baseline Infrastructure'
    END AS healthcare_efficiency_segment

FROM 
    `project-bdf31d56-9ef7-49d1-8a9.medical_analytics.healthcare_outcomes_staging`

WHERE 
    year >= 2000 -- Filter for modern data points to keep analysis relevant

ORDER BY 
    year DESC, 
    life_expectancy DESC;
