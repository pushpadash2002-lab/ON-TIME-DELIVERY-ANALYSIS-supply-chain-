USE Olist_Delivery

SELECT *FROM DBO.customers

--Defining Customer_id from customer table AS PRIMARY KEY

ALTER TABLE dbo.customers ALTER COLUMN customer_id VARCHAR(50) NOT NULL
ALTER TABLE dbo.customers ADD CONSTRAINT pk_customers PRIMARY KEY(customer_id)

SELECT DISTINCT(customer_state) FROM DBO.customers

--CREATING A lookup table named "state_lookup" for "state" table

CREATE TABLE state_lookup (
  state_code CHAR(2) NOT NULL PRIMARY KEY,
  state_name VARCHAR(50) NOT NULL
);

INSERT INTO state_lookup (state_code, state_name) VALUES
('AC','Acre'),('AL','Alagoas'),('AM','Amazonas'),('AP','Amapá'),
('BA','Bahia'),('CE','Ceará'),('DF','Distrito Federal'),('ES','Espírito Santo'),
('GO','Goiás'),('MA','Maranhão'),('MG','Minas Gerais'),('MS','Mato Grosso do Sul'),
('MT','Mato Grosso'),('PA','Pará'),('PB','Paraíba'),('PE','Pernambuco'),
('PI','Piauí'),('PR','Paraná'),('RJ','Rio de Janeiro'),('RN','Rio Grande do Norte'),
('RO','Rondônia'),('RR','Roraima'),('RS','Rio Grande do Sul'),('SC','Santa Catarina'),
('SE','Sergipe'),('SP','São Paulo'),('TO','Tocantins');

--Renaming the "customer_sate" from "customers" table and "state_code" from "state_lookup" table to "CUSTOMER_STATE_CODE"

EXEC sp_rename 'customers.customer_state','customer_state_code','COLUMN'

EXEC sp_rename 'state_lookup.state_code','customer_state_code','COLUMN'
SELECT * FROM state_lookup


--Defining "order_id" column from orders table as PRIMARY KEY

ALTER TABLE dbo.orders ALTER COLUMN order_id VARCHAR(50) NOT NULL
ALTER TABLE dbo.orders ADD CONSTRAINT pk_orders PRIMARY KEY(order_id)

SELECT * FROM orders

SELECT * FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE WHERE TABLE_NAME='orders' AND COLUMN_NAME='order_id'


----Defining "product_id" column from products table as PRIMARY KEY

ALTER TABLE products ALTER COLUMN product_id VARCHAR(50) NOT NULL
ALTER TABLE products ADD CONSTRAINT pk_products PRIMARY KEY(product_id)


SELECT COUNT(product_id) FROM products


----Defining "seller_id" column from sellers table as PRIMARY KEY

ALTER TABLE sellers ALTER COLUMN seller_id VARCHAR(50) NOT NULL
ALTER TABLE sellers ADD CONSTRAINT pk_sellers PRIMARY KEY(seller_id)

SELECT COUNT(seller_id) FROM sellers

--Renaming the column names in "product_category_name_translation" table

EXEC sp_rename 'product_category_name_translation.column1','product_category_name','COLUMN'
EXEC sp_rename 'product_category_name_translation.column2','product_category_name_english','COLUMN'

DELETE FROM product_category_name_translation
WHERE product_category_name = 'product_category_name'

SELECT * FROM product_category_name_translation
