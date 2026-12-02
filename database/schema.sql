-- Script SQL do guia (seção 3 — "Script SQL para o MySQL Workbench")
-- Cria o banco, a tabela usada pelo model User (app/models/user.py) e dois usuários de exemplo.
-- Pode ser executado no MySQL Workbench ou pelo terminal:
--   mysql -u root -p < database/schema.sql

CREATE DATABASE IF NOT EXISTS meu_banco_flask CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE meu_banco_flask;

CREATE TABLE IF NOT EXISTS usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    senha VARCHAR(120) NOT NULL,
    tipo_usuario VARCHAR(20) NOT NULL DEFAULT 'comum'
);

-- INSERT IGNORE evita erro de e-mail duplicado se o script for executado mais de uma vez
INSERT IGNORE INTO usuarios (nome, email, senha, tipo_usuario) VALUES
('Administrador do Sistema', 'admin@email.com', 'admin123', 'admin'),
('Marlon Silva', 'marlon@email.com', 'senha123', 'comum');
