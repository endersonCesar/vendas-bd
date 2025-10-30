-- ================================================
-- SCHEMA: Loja / E-commerce básico
-- Banco: PostgreSQL
-- ================================================

-- Criação do schema vendas
CREATE SCHEMA vendas;

-- Criação da tabela de produtos
CREATE TABLE vendas.products (
    id bigserial  primary key,
    name VARCHAR NOT NULL,
    sku VARCHAR UNIQUE NOT NULL,
    price NUMERIC(10, 2) NOT NULL CHECK (price >= 0),
    stock_qty INTEGER NOT NULL DEFAULT 0 CHECK (stock_qty >= 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

-- Criação da tabela de clientes
CREATE TABLE vendas.customers (
    id bigserial  primary key,
    name VARCHAR NOT NULL,
    email VARCHAR UNIQUE NOT NULL,
    document VARCHAR UNIQUE NOT NULL, -- CPF/CNPJ
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

-- Criação da tabela de pedidos
CREATE TABLE vendas.orders (
  id bigserial  primary key,
    customer_id INTEGER NOT NULL REFERENCES vendas.customers(id) ON DELETE CASCADE,
    total_amount integer,
    status VARCHAR,
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

-- Criação da tabela de itens do pedido
CREATE TABLE vendas.order_items (
  id bigserial  primary key,
    order_id INTEGER NOT NULL REFERENCES vendas.orders(id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES vendas.products(id),
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    line_total NUMERIC(12, 2) GENERATED ALWAYS AS (unit_price * quantity) STORED
);

-- ================================================
-- Índices para performance
-- ================================================

CREATE INDEX idx_products_sku ON vendas.products (sku);
CREATE INDEX idx_customers_email ON vendas.customers (email);
CREATE INDEX idx_orders_customer_id ON vendas.orders (customer_id);
CREATE INDEX idx_order_items_order_id ON vendas.order_items (order_id);
CREATE INDEX idx_order_items_product_id ON vendas.order_items (product_id);

-- ================================================
-- View opcional para consultar pedidos com cliente
-- ================================================

CREATE OR REPLACE VIEW vendas.v_orders_with_customer AS
SELECT
    o.id AS order_id,
    c.name AS customer_name,
    c.email AS customer_email,
    o.total_amount,
    o.status,
    o.created_at
FROM vendas.orders o
JOIN vendas.customers c ON c.id = o.customer_id;


select * from vendas.orders;
