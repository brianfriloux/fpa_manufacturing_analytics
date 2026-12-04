-- Excel Data tab export
-- Grain: one row per month x plant x product
-- Combines fact_pnl (by account) with fact_production (units, scrap),
-- dim_plant (plant name), and dim_product (product name)

SELECT
    f.month_key AS month,
    EXTRACT(YEAR FROM f.month_key)::int AS year,
    EXTRACT(YEAR FROM f.month_key)::int || '-Q' || EXTRACT(QUARTER FROM f.month_key)::int AS quarter,
    pl.plant_name AS plant,
	pr.product_name AS product,
    p.units_sold_actual, 
	p.units_sold_budget, 
	p.scrap_units_actual, 
	p.units_produced_actual,
    SUM(f.actual) FILTER (WHERE f.account_id = 4000) AS net_sales_act,
    SUM(f.budget) FILTER (WHERE f.account_id = 4000) AS net_sales_bud,
    SUM(f.actual) FILTER (WHERE f.account_id = 5000) AS direct_mat_act,
    SUM(f.budget) FILTER (WHERE f.account_id = 5000) AS direct_mat_bud,
    SUM(f.actual) FILTER (WHERE f.account_id = 5100) AS direct_labor_act,
    SUM(f.budget) FILTER (WHERE f.account_id = 5100) AS direct_labor_bud,
    SUM(f.actual) FILTER (WHERE f.account_id = 5200) AS mfg_overhead_act,
    SUM(f.budget) FILTER (WHERE f.account_id = 5200) AS mfg_overhead_bud,
    SUM(f.actual) FILTER (WHERE f.account_id = 5300) AS scrap_rework_act,
    SUM(f.budget) FILTER (WHERE f.account_id = 5300) AS scrap_rework_bud,
    SUM(f.actual) FILTER (WHERE f.account_id = 6000) AS sga_act,
    SUM(f.budget) FILTER (WHERE f.account_id = 6000) AS sga_bud,
    SUM(f.actual) FILTER (WHERE f.account_id = 6100) AS rd_act,
    SUM(f.budget) FILTER (WHERE f.account_id = 6100) AS rd_bud
FROM fact_pnl f
JOIN fact_production p ON f.month_key = p.month_key 
	AND f.plant_id = p.plant_id 
	AND f.product_id = p.product_id
JOIN dim_plant pl ON f.plant_id = pl.plant_id
JOIN dim_product pr ON f.product_id = pr.product_id
GROUP BY f.month_key, pl.plant_name, pr.product_name,
         p.units_sold_actual, p.units_sold_budget, p.scrap_units_actual, p.units_produced_actual
ORDER BY f.month_key, pl.plant_name, pr.product_name;