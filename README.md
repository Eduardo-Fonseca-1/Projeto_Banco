README - Banco de Dados de Jogos
Nome dos Participantes:
Giovana Brock 
Eduardo Fonseca 

Descrição do Projeto

Este projeto consiste na criação de um banco de dados relacional chamado bd_jogos, com o objetivo de armazenar informações sobre jogos e seus respectivos gêneros.

O sistema utiliza um modelo relacional com três tabelas principais:

jogos: armazena os dados dos jogos
generos: armazena os tipos de gêneros (ação, RPG, etc.)
jogo_generos: tabela intermediária responsável por representar o relacionamento muitos-para-muitos (N:N)

Esse modelo permite que:

Um jogo tenha vários gêneros
Um gênero esteja associado a vários jogos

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
(1, 2),
(1, 4),
(2, 1),
(2, 2),
(3, 3),
(3, 4);

SELECT
jogos.titulo AS "Nome do Jogo",
generos.nome_genero AS "Gênero/Tag"
FROM jogo_generos
INNER JOIN jogos ON jogo_generos.jogo_id = jogos.id
INNER JOIN generos ON jogo_generos.genero_id = generos.id;
