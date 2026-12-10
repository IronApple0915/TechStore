CREATE TABLE product (
    product_id          INT GENERATED ALWAYS AS IDENTITY (START WITH 1, INCREMENT BY 1) PRIMARY KEY,
    product_name        VARCHAR(100)  NOT NULL,
    product_description VARCHAR(500)  NOT NULL,
    product_color       VARCHAR(30)   NOT NULL,
    product_size        VARCHAR(30)   NOT NULL,
    product_price       DECIMAL(10,2) NOT NULL
);
