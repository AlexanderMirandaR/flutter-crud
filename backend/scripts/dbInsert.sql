-- =====================================================
-- Script de Inserção de Dados Iniciais
-- Desafio Final - Desenvolvimento Mobile II
-- =====================================================

USE crud_app;

-- =====================================================
-- Dados Iniciais de Clientes
-- =====================================================
INSERT INTO clientes (nome, sobrenome, email, idade, avatarUrl) VALUES
('João', 'Silva', 'joao.silva@email.com', 28, NULL),
('Maria', 'Santos', 'maria.santos@email.com', 32, NULL),
('Pedro', 'Oliveira', 'pedro.oliveira@email.com', 25, NULL),
('Ana', 'Costa', 'ana.costa@email.com', 30, NULL),
('Carlos', 'Ferreira', 'carlos.ferreira@email.com', 35, NULL);

-- =====================================================
-- Dados Iniciais de Produtos
-- =====================================================
INSERT INTO produtos (nome, descricao, preco, data_atualizado) VALUES
('Notebook Dell', 'Notebook Dell Inspiron 15, 8GB RAM, 256GB SSD', 3500.00, NOW()),
('Mouse Logitech', 'Mouse sem fio Logitech MX Master 3', 450.00, NOW()),
('Teclado Mecânico', 'Teclado mecânico RGB, switches blue', 280.00, NOW()),
('Monitor LG', 'Monitor LG 27 polegadas Full HD IPS', 1200.00, NOW()),
('Headset Gamer', 'Headset HyperX Cloud II com microfone', 350.00, NOW());

-- Verificar dados inseridos
SELECT 'Clientes inseridos:' AS info;
SELECT * FROM clientes;

SELECT 'Produtos inseridos:' AS info;
SELECT * FROM produtos;
