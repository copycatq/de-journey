begin;

truncate order_reviews;

COPY order_reviews
FROM 'D:/olist_data/olist_order_reviews_dataset.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

commit;

select 
count(*)
from order_reviews;
