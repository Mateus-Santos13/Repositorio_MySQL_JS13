-- Exercício 2
CREATE DATABASE db_pizzaria_legal;

USE db_pizzaria_legal;

CREATE TABLE tb_categorias (
    id_categoria INT PRIMARY KEY AUTO_INCREMENT,
    nome_categoria VARCHAR(50) NOT NULL,
    descricao TEXT,
    tamanho VARCHAR(30)
);

CREATE TABLE tb_pizzas (
    id_pizza INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    ingredientes TEXT NOT NULL,
    preco DECIMAL(6,2) NOT NULL,
    borda_recheada BOOLEAN,
    id_categoria INT,
    
    FOREIGN KEY (id_categoria) REFERENCES tb_categorias(id_categoria)
);

INSERT INTO tb_categorias (nome_categoria, descricao, tamanho) VALUES
('Tradicional', 'Sabores clássicos da casa', 'Grande'),
('Especial', 'Sabores diferenciados', 'Grande'),
('Premium', 'Ingredientes nobres', 'Grande'),
('Doce', 'Sabores doces', 'Média'),
('Vegetariana', 'Sem carne', 'Grande');


INSERT INTO tb_pizzas (nome, ingredientes, preco, borda_recheada, id_categoria) VALUES
('Mussarela', 'Molho, mussarela, orégano', 40.00, false, 1),
('Calabresa', 'Molho, calabresa, cebola', 45.00, true, 1),
('Portuguesa', 'Molho, presunto, ovo, cebola', 55.00, true, 2),
('Frango com Catupiry', 'Molho, frango, catupiry', 60.00, true, 2),
('Camarão Especial', 'Molho, camarão, queijo especial', 95.00, true, 3),
('Chocolate', 'Chocolate ao leite, morango', 50.00, false, 4),
('Romeu e Julieta', 'Queijo, goiabada', 48.00, false, 4),
('Vegetariana Supreme', 'Molho, brócolis, tomate, palmito', 65.00, false, 5);

-- Pizzas com valor maior que R$45,00
SELECT * FROM tb_pizzas
WHERE preco > 45.00;

-- Pizzas com valor entre R$50,00 e R$100,00
SELECT * FROM tb_pizzas
WHERE preco BETWEEN 50.00 AND 100.00;

-- Pizzas com letra "M"
SELECT * FROM tb_pizzas
WHERE nome LIKE '%M%';

-- INNER JOIN (todos os dados)
SELECT p.*, c.nome_categoria, c.tamanho
FROM tb_pizzas p
INNER JOIN tb_categorias c
ON p.id_categoria = c.id_categoria;

-- INNER JOIN trazendo apenas uma categoria específica (ex: Doces)
SELECT p.nome, p.preco, c.nome_categoria
FROM tb_pizzas p
INNER JOIN tb_categorias c
ON p.id_categoria = c.id_categoria
WHERE c.nome_categoria = 'Doce';