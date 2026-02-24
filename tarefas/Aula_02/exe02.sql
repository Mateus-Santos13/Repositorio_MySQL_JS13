-- Exercício 2
-- Criação do Banco de Dados
CREATE DATABASE db_ecommerce;

-- Utilização do Banco de Dados
USE db_ecommerce;

-- Criação da Tabela de Produtos
CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(150) NOT NULL,
    categoria VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    estoque INT NOT NULL,
    data_cadastro DATE NOT NULL,
    PRIMARY KEY (id)
);

-- Inserção de Registros na Tabela
INSERT INTO tb_produtos (nome, categoria, preco, estoque, data_cadastro) VALUES
('Notebook Dell Inspiron', 'Informática', 3500.00, 10, '2025-01-10'),
('Smartphone Samsung Galaxy', 'Celulares', 2200.00, 15, '2025-01-12'),
('Mouse Gamer Logitech', 'Acessórios', 250.00, 50, '2025-01-15'),
('Teclado Mecânico Redragon', 'Acessórios', 450.00, 30, '2025-01-18'),
('Smart TV 50 Polegadas', 'Eletrônicos', 2800.00, 8, '2025-01-20'),
('Geladeira Brastemp', 'Eletrodomésticos', 3200.00, 5, '2025-01-22'),
('Fone de Ouvido Bluetooth', 'Acessórios', 180.00, 40, '2025-01-25'),
('Cadeira Gamer', 'Móveis', 750.00, 12, '2025-01-28');

-- SELECT: Produtos com valor maior que 500
select id, nome, categoria, concat('R$ ', FORMAT(preco,2,'pt_BR')) as preco, estoque, DATE_FORMAT(data_cadastro, '%d/%m/%Y') as Data_cadastro  from tb_produtos WHERE preco > 500;

-- SELECT: Produtos com valor menor que 500
select id, nome, categoria, concat('R$ ', FORMAT(preco,2,'pt_BR')) as preco, estoque, DATE_FORMAT(data_cadastro, '%d/%m/%Y') as Data_cadastro  from tb_produtos WHERE preco < 500;

-- Atualização de um registro (alterando preço)
UPDATE tb_produtos
SET preco = 499.90
WHERE id = 4;

-- Verificando atualização
select id, nome, categoria, concat('R$ ', FORMAT(preco,2,'pt_BR')) as preco, estoque, DATE_FORMAT(data_cadastro, '%d/%m/%Y') as Data_cadastro  from tb_produtos
WHERE id = 4;