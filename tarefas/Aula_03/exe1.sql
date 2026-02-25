-- Exercício 1
CREATE DATABASE db_generation_game_online;

USE db_generation_game_online;

CREATE TABLE tb_classes (
    id_classe INT PRIMARY KEY AUTO_INCREMENT,
    nome_classe VARCHAR(50) NOT NULL,
    tipo_ataque VARCHAR(50) NOT NULL,
    descricao TEXT
    );
    
    CREATE TABLE tb_personagens (
    id_personagem INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    nivel INT NOT NULL,
    poder_ataque INT NOT NULL,
    poder_defesa INT NOT NULL,
    id_classe INT,
    
    FOREIGN KEY (id_classe) REFERENCES tb_classes(id_classe)
);

INSERT INTO tb_classes (nome_classe, tipo_ataque, descricao) VALUES
('Guerreiro', 'Físico', 'Especialista em combate corpo a corpo'),
('Mago', 'Mágico', 'Usa feitiços de longo alcance'),
('Arqueiro', 'Distância', 'Ataques rápidos e precisos'),
('Paladino', 'Físico/Mágico', 'Alta defesa e suporte'),
('Assassino', 'Físico', 'Alto dano crítico');

INSERT INTO tb_personagens (nome, nivel, poder_ataque, poder_defesa, id_classe) VALUES
('Arthas', 10, 2500, 1800, 1),
('Merlin', 12, 3000, 1500, 2),
('Legolas', 8, 2200, 1200, 3),
('Uther', 15, 1800, 2500, 4),
('Valeera', 9, 2700, 1100, 5),
('Grom', 11, 2100, 1900, 1),
('Jaina', 13, 3200, 1400, 2),
('Sylvanas', 14, 2800, 1700, 3);

INSERT INTO tb_personagens (nome, nivel, poder_ataque, poder_defesa, id_classe) VALUES
('Carmin', 5, 2000, 2500, 1),
('Coral', 12, 1000, 3000, 2)
;
-- Ataque maior que 2000
SELECT * FROM tb_personagens
WHERE poder_ataque > 2000;

-- Defesa entre 1000 e 2000
SELECT * FROM tb_personagens
WHERE poder_defesa BETWEEN 1000 AND 2000;

-- Personagens com letra "C"
SELECT * FROM tb_personagens
WHERE nome LIKE '%C%';

-- INNER JOIN (todas as informações)
SELECT p.*, c.nome_classe, c.tipo_ataque
FROM tb_personagens p
INNER JOIN tb_classes c
ON p.id_classe = c.id_classe;

-- INNER JOIN trazendo apenas Arqueiros
SELECT p.nome, p.nivel, p.poder_ataque, p.poder_defesa, c.nome_classe
FROM tb_personagens p
INNER JOIN tb_classes c
ON p.id_classe = c.id_classe
WHERE c.nome_classe = 'Arqueiro';