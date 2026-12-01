-- QUESTION : Add a column is_duplicate ( TRUE / FALSE ) to every row in raw_customers . A row is a
-- duplicate if another row exists with the same customer_id and email but an earlier updated_at . Keep
-- all rows but flag the non-latest ones as duplicates.

CREATE TABLE raw_customers (
id SERIAL PRIMARY KEY,
customer_id INT,
name VARCHAR(100),
email VARCHAR(100),
phone VARCHAR(20),
updated_at TIMESTAMP
);
INSERT INTO raw_customers (customer_id, name, email, phone, updated_at) VALUES
(101, 'Alice Smith', 'alice@email.com', '9876543210', '2024-01-10 08:00:00'),
(101, 'Alice Smith', 'alice@email.com', '9876543210', '2024-01-15 10:00:00'), 
(102, 'Bob Jones', 'bob@email.com', '8765432109', '2024-01-08 09:00:00'),
(102, 'Bob J.', 'bob@email.com', '8765432109', '2024-01-20 11:00:00'), 
(103, 'Carol White', 'carol@email.com', '7654321098', '2024-01-05 07:00:00'),
(104, 'Dave Brown', 'dave@email.com', '6543210987', '2024-01-12 06:00:00'),
(104, 'Dave Brown', 'dave@email.com', '6543210987', '2024-01-12 06:00:00'); 



-- SOLUTION

with cte as (select
  customer_id,
  name,
  updated_at,
  rank() over(partition by customer_id,email order by updated_at desc) as rnk
from raw_customers)
select 
  customer_id,
  name,
  updated_at,
  case 
    when rnk = 1 then 'FALSE' else 'TRUE' end as is_duplicate
from cte
