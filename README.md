# 🗃️ Banco de Dados de Vendas - PostgreSQL

Este projeto contém um banco de dados PostgreSQL com estrutura para um sistema de vendas/e-commerce básico, rodando em Docker.

## 📋 Pré-requisitos

- Docker
- Docker Compose

## 🏗️ Estrutura do Banco

O banco possui as seguintes tabelas no schema `vendas`:

- **products** - Produtos da loja
- **customers** - Clientes
- **orders** - Pedidos
- **order_items** - Itens dos pedidos
- **v_orders_with_customer** - View para consultar pedidos com informações do cliente

## 🚀 Como executar

### 1. Clone o repositório (se necessário)
```bash
cd /home/n904/Documentos/feriados-db-main
```

### 2. Subir o container
```bash
docker compose up -d
```

### 3. Verificar se está rodando
```bash
docker ps
```

Você deve ver um container chamado `vendas-db` rodando.

## 📊 Informações de Conexão

- **Host:** `localhost`
- **Porta:** `5433`
- **Database:** `vendas_db`
- **Usuário:** `postgres`
- **Senha:** `MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKB`
- **Schema:** `vendas`

## 🔧 Comandos Úteis

### Conectar ao banco via terminal
```bash
docker exec -it vendas-db psql -U postgres -d vendas_db
```

### Ver tabelas criadas
```bash
docker exec -it vendas-db psql -U postgres -d vendas_db -c "\dt vendas.*"
```

### Ver views criadas
```bash
docker exec -it vendas-db psql -U postgres -d vendas_db -c "\dv vendas.*"
```

### Verificar logs do container
```bash
docker logs vendas-db
```

### Parar o container
```bash
docker compose down
```

### Reiniciar o container
```bash
docker compose restart
```

## 📝 Exemplos de Uso

### Inserir dados de exemplo
```sql
-- Conecte ao banco e execute:

-- Inserir produtos
INSERT INTO vendas.products (name, sku, price, stock_qty) VALUES
('Notebook Dell', 'DELL-001', 2500.00, 10),
('Mouse Logitech', 'LOG-MOUSE-001', 89.90, 50),
('Teclado Mecânico', 'TECLADO-001', 299.90, 25);

-- Inserir clientes
INSERT INTO vendas.customers (name, email, document) VALUES
('João Silva', 'joao@email.com', '12345678901'),
('Maria Santos', 'maria@email.com', '98765432100');

-- Inserir pedido
INSERT INTO vendas.orders (customer_id, total_amount, status) VALUES
(1, 2589.90, 'pendente');

-- Inserir itens do pedido
INSERT INTO vendas.order_items (order_id, product_id, unit_price, quantity) VALUES
(1, 1, 2500.00, 1),
(1, 2, 89.90, 1);
```

### Consultas úteis
```sql
-- Ver todos os pedidos com informações do cliente
SELECT * FROM vendas.v_orders_with_customer;

-- Ver produtos em estoque
SELECT name, sku, stock_qty FROM vendas.products WHERE stock_qty > 0;

-- Ver detalhes de um pedido
SELECT 
    o.id as pedido_id,
    c.name as cliente,
    p.name as produto,
    oi.quantity as quantidade,
    oi.unit_price as preco_unitario,
    oi.line_total as total_item
FROM vendas.orders o
JOIN vendas.customers c ON c.id = o.customer_id
JOIN vendas.order_items oi ON oi.order_id = o.id
JOIN vendas.products p ON p.id = oi.product_id
WHERE o.id = 1;
```

## 🗂️ Estrutura dos Arquivos

```
.
├── docker-compose.yml  # Configuração do Docker Compose
├── init.sql           # Script de criação das tabelas
└── README.md          # Este arquivo
```

## 🔄 Backup e Restore

### Fazer backup
```bash
docker exec vendas-db pg_dump -U postgres vendas_db > backup.sql
```

### Restaurar backup
```bash
docker exec -i vendas-db psql -U postgres vendas_db < backup.sql
```

## 🛠️ Solução de Problemas

### Container não inicia
1. Verifique se a porta 5433 não está sendo usada:
   ```bash
   netstat -tulpn | grep 5433
   ```

2. Verifique os logs:
   ```bash
   docker logs vendas-db
   ```

### Erro de conexão
1. Confirme que o container está rodando:
   ```bash
   docker ps | grep vendas-db
   ```

2. Teste a conexão:
   ```bash
   docker exec vendas-db pg_isready -U postgres
   ```

### Resetar completamente o banco
```bash
docker compose down -v  # Remove volumes também
docker compose up -d    # Recria tudo
```

## 📱 Conectando com Clientes SQL

### DBeaver
- Host: `localhost`
- Port: `5433`
- Database: `vendas_db`
- Username: `postgres`
- Password: `MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKB`

### pgAdmin
- Host: `localhost`
- Port: `5433`
- Database: `vendas_db`
- Username: `postgres`
- Password: `MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKB`

---

## 📄 Licença

Este projeto é de uso livre para fins educacionais.