SELECT size, SUM(units_bought) bought, SUM(units_sold) sold, ROUND(100.0*SUM(units_sold)/SUM(units_bought),1) sell_through_pct FROM style_size_inventory GROUP BY size ORDER BY size;
