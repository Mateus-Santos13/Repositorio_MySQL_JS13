-- Exercício 3

-- Criação do Banco de Dados
CREATE DATABASE db_escola;

-- Utilização do Banco de Dados
USE db_escola;

-- Criação da Tabela de Estudantes
CREATE TABLE tb_estudantes (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    idade INT NOT NULL,
    turma VARCHAR(50) NOT NULL,
    nota DECIMAL(3,1) NOT NULL,
    data_matricula DATE NOT NULL,
    PRIMARY KEY (id)
);

-- Inserção de Registros na Tabela
INSERT INTO tb_estudantes (nome, idade, turma, nota, data_matricula) VALUES
('Lucas Martins', 15, '1º Ano A', 8.5, '2025-02-01'),
('Mariana Souza', 16, '2º Ano B', 6.8, '2025-02-01'),
('Pedro Henrique', 14, '1º Ano A', 7.2, '2025-02-01'),
('Ana Clara', 17, '3º Ano A', 9.0, '2025-02-01'),
('Gabriel Lima', 15, '2º Ano A', 5.9, '2025-02-01'),
('Fernanda Alves', 16, '3º Ano B', 7.8, '2025-02-01'),
('João Victor', 14, '1º Ano B', 4.5, '2025-02-01'),
('Beatriz Costa', 17, '3º Ano A', 8.0, '2025-02-01');

-- SELECT: Estudantes com nota maior que 7.0
SELECT * FROM tb_estudantes
WHERE nota > 7.0;

-- SELECT: Estudantes com nota menor que 7.0
SELECT * FROM tb_estudantes
WHERE nota < 7.0;

-- Atualização de um registro (corrigindo nota)
UPDATE tb_estudantes
SET nota = 7.5
WHERE id = 2;

-- Verificando atualização
SELECT * FROM tb_estudantes
WHERE id = 2;