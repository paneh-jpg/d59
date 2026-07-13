SELECT * FROM customer;
SELECT * FROM product;
SELECT * FROM sale;
SELECT * FROM sale_detail;

-- Viết query lấy sale gồm sale.id, sale.sale_date, customer(id, name), product(id, name),...
-- Index 1: Composite Index trên bảng sale
CREATE INDEX idx_sale_optimal ON sale (customer_id, sale_date);

-- Index 2: Index khóa ngoại 
CREATE INDEX idx_sale_detail_sale_id ON sale_detail (sale_id);

SELECT 
    s.id AS sale_id,
    s.sale_date,
    c.customer_code,
    c.full_name AS customer_name,
    p.product_code,
    p.product_name,
    sd.quantity,
    sd.total_price
FROM sale s
JOIN customer c ON s.customer_id = c.id
JOIN sale_detail sd ON s.id = sd.sale_id
JOIN product p ON sd.product_id = p.id
WHERE s.customer_id = 1          -- Khách hàng 
  AND s.sale_date = '2025-07-21';     -- Ngày