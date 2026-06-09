---> what do the top 10 rows look like?
SELECT TOP 10 * FROM menu;

-- How many items are there with an item_category of 'Snack' and an item_subcategory of 'Warm Option'?
select count(*) from menu
where item_category = 'Snack' and item_subcategory = 'Warm Option';


-- What are the max sales prices for each of the three item subcategories (hot option, warm option, cold option)? List from highest price to lowest.
select item_subcategory, max(sale_price_usd) as max_sales_price
from menu
group by item_subcategory
order by max_sales_price desc;

use warehouse warehouse_malek;
drop warehouse warehouse_malek;
create warehouse warehouse_malek;
show warehouses;



    