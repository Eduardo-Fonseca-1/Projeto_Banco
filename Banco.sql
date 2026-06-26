DROP DATABASE IF EXISTS bd_jogos;
CREATE DATABASE bd_jogos;
USE bd_jogos;

CREATE TABLE jogos (
id INT PRIMARY KEY AUTO_INCREMENT,
titulo VARCHAR(100) NOT NULL,
ano_lancamento INT
);

CREATE TABLE generos (
id INT PRIMARY KEY AUTO_INCREMENT,
nome_genero VARCHAR(50) NOT NULL
);

CREATE TABLE jogo_generos (
jogo_id INT,
genero_id INT,
FOREIGN KEY (jogo_id) REFERENCES jogos(id),
FOREIGN KEY (genero_id) REFERENCES generos(id),
PRIMARY KEY (jogo_id, genero_id)
);

INSERT INTO jogos (titulo, ano_lancamento) VALUES
('The Legend of Zelda: Breath of the Wild', 2017),
('God of War', 2018),
('The Witcher 3: Wild Hunt', 2015);

INSERT INTO generos (nome_genero) VALUES
('Ação'),
('Aventura'),
('RPG'),
('Mundo Aberto');

INSERT INTO jogo_generos (jogo_id, genero_id) VALUES
(1, 2), -- Zelda - Aventura
(1, 4), -- Zelda - Mundo Aberto
(2, 1), -- God of War - Ação
(2, 2), -- God of War - Aventura
(3, 3), -- Witcher 3 - RPG
(3, 4); -- Witcher 3 - Mundo Aberto

SELECT
jogos.titulo AS "Nome do Jogo",
generos.nome_genero AS "Gênero/Tag"
FROM jogo_generos
INNER JOIN jogos ON jogo_generos.jogo_id = jogos.id
INNER JOIN generos ON jogo_generos.genero_id = generos.id;