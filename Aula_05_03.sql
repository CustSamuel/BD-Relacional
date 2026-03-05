CREATE DATABASE IF NOT EXISTS loja_samuel
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

CREATE DATABASE IF NOT EXISTS aula05_03;
	USE aula05_03;

CREATE TABLE IF NOT EXISTS categorias (
	id_categoria BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
	nome VARCHAR (100) NOT NULL UNIQUE,
	criado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
	alterado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE NOW()
);

CREATE TABLE IF NOT EXISTS produtos (
	id_produto BIGINT UNSIGNED AUTO_INCREMENT,
	nome VARCHAR (255) NOT NULL,
	descricao TEXT NULL,
	validade DATE NULL,
	valor_unitario DECIMAL (10,2),
	unidade VARCHAR(4),
	categoria_id BIGINT,

		-- Declarações de CONSTRANTS
		CONSTRAINT pk_produto PRIMARY KEY (id_produto), 
        CONSTRAINT uq_nome_produto UNIQUE(nome), 
        CONSTRAINT ck_valor_produto CHECK(valor_unitario >= 0),

		-- Relacionamento
		CONSTRAINT fk_produto_categoria FOREIGN KEY (categoria_id) 
        REFERENCES categorias (id_categoria)

);