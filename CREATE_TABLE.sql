CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    items_per_pack INT NOT NULL,
    color VARCHAR(50),
    characteristics TEXT,
    country VARCHAR(100) NOT NULL,
    manufacturer VARCHAR(150) NOT NULL,
    expiration_date DATE
);
CREATE TABLE placements (
    placement_id SERIAL PRIMARY KEY,
    warehouse_number INT NOT NULL,
    product_id INT NOT NULL,
    packs_count INT NOT NULL,
    shipment_date DATE NOT NULL,
    weight NUMERIC(10, 2) NOT NULL,
    is_received BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT fk_product 
        FOREIGN KEY (product_id) 
        REFERENCES products (product_id) 
        ON UPDATE CASCADE 
        ON DELETE CASCADE
);
