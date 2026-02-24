-- Exercício 1
CREATE DATABASE db_ex1_RH;

USE db_ex1_RH;


-- Criação da Tabela de Colaboradores
CREATE TABLE tb_colaboradores (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    cargo VARCHAR(100) NOT NULL,
    departamento VARCHAR(100) NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    data_admissao DATE NOT NULL,
    PRIMARY KEY (id)
);

-- Inserção de Registros na Tabela
INSERT INTO tb_colaboradores (nome, cargo, departamento, salario, data_admissao) VALUES
('Álvaro Montoro', 'Analista de RH', 'Recursos Humanos', 2500.00, '2022-03-15'),
('Jordan Barrera', 'Assistente Administrativo', 'Administrativo', 1800.00, '2023-01-10'),
('Alexander Barbosa', 'Desenvolvedora', 'TI', 3500.00, '2021-08-20'),
('Alex Telles', 'Auxiliar de Produção', 'Produção', 1500.00, '2023-05-05'),
('Danilo', 'Coordenadora Financeira', 'Financeiro', 4200.00, '2020-11-30');


-- SELECT: Colaboradores com salário maior que 2000
-- colaboradores (nome, cargo, departamento, salario, data_admissao)
select id, nome, cargo, departamento, concat('R$ ', FORMAT(salario,2,'pt_BR')) as salario, DATE_FORMAT(data_admissao, '%d/%m/%Y') as Data_Admissao  from tb_colaboradores WHERE salario > 2000;

-- SELECT: Colaboradores com salário menor que 2000
select id, nome, cargo, departamento, concat('R$ ', FORMAT(salario,2,'pt_BR')) as salario, DATE_FORMAT(data_admissao, '%d/%m/%Y') as Data_Admissao  from tb_colaboradores WHERE salario < 2000;

-- Atualização de um registro (aumento salarial)
UPDATE tb_colaboradores
SET salario = 2000.00
WHERE id = 4;

-- Verificando atualização
SELECT * FROM tb_colaboradores
WHERE id = 4;

-- Vendo a tabela sem restrições
SeleCT * FrOm tb_colaboradores;
