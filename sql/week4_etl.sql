begin;

truncate order_reviews;

COPY order_reviews
FROM 'D:/olist_data/olist_order_reviews_dataset.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

commit;

select 
count(*)
from order_reviews;


CREATE TABLE IF NOT EXISTS order_reviews_stg (LIKE order_reviews);

begin;

truncate order_reviews_stg;

COPY order_reviews_stg
FROM 'D:/olist_data/olist_order_reviews_dataset.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

commit;

select 
count(*),
COUNT(DISTINCT (review_id, order_id))
from order_reviews_stg;


begin;

truncate order_reviews;

INSERT INTO order_reviews SELECT * from order_reviews_stg;

commit;

select 
count(*)
from order_reviews;