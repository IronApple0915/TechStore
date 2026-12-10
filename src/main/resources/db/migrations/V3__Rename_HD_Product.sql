-- Rebrand the sample catalog to Apple products for AA Computers and Technology.
-- A new migration (instead of editing V2) keeps Flyway's checksums valid for any
-- database that already ran V1 and V2.
UPDATE product SET product_name = '14 inch MacBook Pro',
    product_description = 'Pro laptop with Apple silicon, a Liquid Retina XDR display and all-day battery life.',
    product_color = 'Space Black', product_size = '14 in', product_price = 1599.00
WHERE product_id = 1;

UPDATE product SET product_name = 'iPhone 18 Pro',
    product_description = 'Apple''s pro iPhone with an advanced camera system, ProMotion display and titanium design.',
    product_color = 'Natural', product_size = '6.3 in', product_price = 1099.00
WHERE product_id = 2;

UPDATE product SET product_name = '11 inch iPad Pro',
    product_description = 'Ultra-thin iPad with an Ultra Retina XDR display, Apple Pencil Pro and Magic Keyboard support.',
    product_color = 'Silver', product_size = '11 in', product_price = 999.00
WHERE product_id = 3;

UPDATE product SET product_name = 'AirPods Pro 3',
    product_description = 'Wireless earbuds with Active Noise Cancellation, Transparency mode and personalized Spatial Audio.',
    product_color = 'White', product_size = 'One Size', product_price = 249.00
WHERE product_id = 4;

UPDATE product SET product_name = 'Pro Display XDR',
    product_description = '32-inch 6K Retina display with extreme dynamic range for professional color work.',
    product_color = 'Silver', product_size = '32 in', product_price = 4999.00
WHERE product_id = 5;

UPDATE product SET product_name = 'Magic Keyboard',
    product_description = 'Wireless, rechargeable keyboard with a slim profile and comfortable, precise typing.',
    product_color = 'White', product_size = 'Standard', product_price = 99.00
WHERE product_id = 6;

UPDATE product SET product_name = 'Magic Mouse',
    product_description = 'Wireless, rechargeable mouse with a Multi-Touch surface for swipes and scrolling.',
    product_color = 'White', product_size = 'Standard', product_price = 79.00
WHERE product_id = 7;

UPDATE product SET product_name = 'Apple Watch Series 12',
    product_description = 'Smartwatch with health and fitness tracking, an always-on Retina display and safety features.',
    product_color = 'Jet Black', product_size = '46 mm', product_price = 399.00
WHERE product_id = 8;
