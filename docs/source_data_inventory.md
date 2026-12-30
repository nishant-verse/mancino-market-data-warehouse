
| file name | description | primary key | grain | no.of rows | no.of columns |
| --- | --- | --- | --- | --- | --- |
| customers.csv | customer details eg.(contact,address,dates,...) | customer_id | one customer | 5000 | 17 | 
| inventory_events.csv | details about event time,location,reason | event timestamp | one event | 26215 | 5 |
| product_store_inventory.csv | inventory details | product_id+store_id | one product-store combination | 7970 | 6 |
| products.csv | product details | product_id | one product | 1500 | 8 |
| promo_class_dataset_clean.csv | promo details eg.(start_date,end_date,...) | pending | pending | 3300 | 20 |
| promotion_items.csv | promotion-product assocation | promotion_id+product_id | one promotion-product combination(not sure) | 3099 | 2 |
| promotion_stores.csv | promotion-store assocation | pending | pending | 149 | 2 |
| promotions.csv | promotion details | promotion_id | one promotion | 264 | 14 |
| stores.csv | store details | store_id | one store | 5 | 9 |
| transaction_line_items.csv | transaction_line details | transaction_id+line_no| one transaction line | 504000 | 8 |
| transaction_promotions.csv | transaction_line-promotion assocation | transaction_id+line_no+promotion_id | pending | 68573 | 5 |
| transactions.csv | transaction details | transaction_id+store_id | one transaction-store combination | 167823 | 10 |