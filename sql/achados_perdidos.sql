-- Arquivo movido para src/main/resources/sql/database.sql
-- Este arquivo contém o esquema e dados de exemplo para o projeto Inferno.
-- Originalmente em `../database.sql`.

-- =====================================================
-- Sistema de Achados e Perdidos - Banco de Dados
-- Schema compativel com o projeto Inferno (com.inferno.*)
-- =====================================================

DROP DATABASE IF EXISTS achados_perdidos;
CREATE DATABASE achados_perdidos
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_unicode_ci;

USE achados_perdidos;

-- =====================================================
-- Tabela principal: item
-- =====================================================
CREATE TABLE item (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    descricao       VARCHAR(120) NOT NULL,
    categoria       VARCHAR(40)  NOT NULL,
    local_encontro  VARCHAR(80)  NOT NULL,
    data_encontro   DATE         NOT NULL,
    status          ENUM('ACHADO', 'DEVOLVIDO') NOT NULL DEFAULT 'ACHADO',
    observacao      VARCHAR(255),
    INDEX idx_status (status),
    INDEX idx_categoria (categoria),
    INDEX idx_data (data_encontro)
) ENGINE=InnoDB;

-- =====================================================
-- Tabela de auditoria (B03)
-- =====================================================
CREATE TABLE audit_log (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    item_id    INT NOT NULL,
    acao       VARCHAR(40) NOT NULL,
    detalhes   VARCHAR(255),
    data_hora  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_item (item_id),
    INDEX idx_data (data_hora),
    FOREIGN KEY (item_id) REFERENCES item(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- =====================================================
-- Dados de exemplo
-- =====================================================
INSERT INTO item (descricao, categoria, local_encontro, data_encontro, status, observacao) VALUES
('iPhone 13 preto',                  'Celular',     'Shopping - Praca de alimentacao', '2026-05-10', 'ACHADO',    'Tela trincada no canto superior'),
('Carteira de couro marrom',         'Documento',   'Rodoviaria - Plataforma 3',       '2026-05-08', 'ACHADO',    'Contem RG e CNH em nome de Maria S.'),
('Mochila Nike preta',               'Bolsa',       'Universidade - Bloco A',          '2026-05-05', 'DEVOLVIDO', 'Devolvida ao aluno do curso de TI'),
('Notebook Dell Inspiron',           'Eletronico',  'Universidade - Biblioteca',       '2026-05-12', 'ACHADO',    'Cor cinza, com etiqueta de patrimonio'),
('Casaco azul marinho tamanho M',    'Roupa',       'Shopping - Cinema',               '2026-05-09', 'ACHADO',    'Marca Hering, esquecido na poltrona'),
('Molho de chaves com 4 chaves',     'Chave',       'Rodoviaria - Bilheteria',         '2026-05-11', 'ACHADO',    'Chaveiro do Corinthians'),
('Oculos de grau Ray-Ban',           'Eletronico',  'Shopping - Loja Renner',          '2026-05-07', 'DEVOLVIDO', 'Devolvido apos reconhecimento de receita'),
('Guarda-chuva preto',               'Outros',      'Rodoviaria - Saida norte',        '2026-05-13', 'ACHADO',    'Cabo de madeira, marca desconhecida'),
('CNH em nome de Joao Silva',        'Documento',   'Universidade - Estacionamento',   '2026-05-14', 'ACHADO',    'Validade ate 2029'),
('Fone de ouvido JBL Bluetooth',     'Eletronico',  'Shopping - Praca central',        '2026-05-06', 'ACHADO',    'Estojo branco, em bom estado');

INSERT INTO audit_log (item_id, acao, detalhes) VALUES
(1, 'CADASTRO',  'Item cadastrado: iPhone 13 preto'),
(2, 'CADASTRO',  'Item cadastrado: Carteira de couro marrom'),
(3, 'CADASTRO',  'Item cadastrado: Mochila Nike preta'),
(3, 'DEVOLUCAO', 'Item marcado como devolvido'),
(4, 'CADASTRO',  'Item cadastrado: Notebook Dell Inspiron'),
(5, 'CADASTRO',  'Item cadastrado: Casaco azul marinho tamanho M'),
(6, 'CADASTRO',  'Item cadastrado: Molho de chaves com 4 chaves'),
(7, 'CADASTRO',  'Item cadastrado: Oculos de grau Ray-Ban'),
(7, 'DEVOLUCAO', 'Item marcado como devolvido'),
(8, 'CADASTRO',  'Item cadastrado: Guarda-chuva preto'),
(9, 'CADASTRO',  'Item cadastrado: CNH em nome de Joao Silva'),
(10, 'CADASTRO', 'Item cadastrado: Fone de ouvido JBL Bluetooth');

CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL
);


TRUNCATE TABLE usuarios;

INSERT INTO usuarios (nome, email, senha) 
VALUES ('Ana', 'ana@email.com', '123');

SELECT * FROM usuarios;