CREATE DATABASE IF NOT EXISTS meu_banco_flask
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

CREATE USER IF NOT EXISTS 'flask_user'@'localhost' IDENTIFIED BY 'senha_flask_123';
GRANT ALL PRIVILEGES ON meu_banco_flask.* TO 'flask_user'@'localhost';
FLUSH PRIVILEGES;

USE meu_banco_flask;

CREATE TABLE IF NOT EXISTS usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    senha VARCHAR(120) NOT NULL,
    tipo_usuario VARCHAR(20) NOT NULL DEFAULT 'comum'
);

INSERT IGNORE INTO usuarios (nome, email, senha, tipo_usuario) VALUES
('Administrador do Sistema', 'admin@email.com', 'admin123', 'admin'),
('Marlon Silva', 'marlon@email.com', 'senha123', 'comum');