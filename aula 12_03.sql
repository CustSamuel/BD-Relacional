USE escola;

DESCRIBE alunos;
INSERT INTO alunos (nome_completo, cpf, data_nasc)
VALUES ('Samuel Custodio', '111.222.333.44', '2005-01-12'),
('Ana Beatriz Silva', '222.333.444.55', '1998-07-23'),
('Carlos Eduardo Lima', '333.444.555.66', '1992-03-15'),
('Mariana Oliveira', '444.555.666.77', '2000-11-05'),
('Lucas Pereira', '555.666.777.88', '1995-06-30'),
('Fernanda Santos', '666.777.888.99', '1988-12-19'),
('Rafael Gomes', '777.888.999.00', '2003-09-02'),
('Camila Rodrigues', '888.999.000.11', '1999-04-27'),
('Thiago Almeida', '999.000.111.22', '1996-08-14'),
('Juliana Costa', '000.111.222.33', '2001-02-10');

SELECT * FROM alunos;

CREATE TABLE produtos (
id_produto BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(255) NOT NULL,
descricao TEXT NULL,
validade DATE NULL,
ativo BOOLEAN DEFAULT 1,
valor_unitario DECIMAL(10,2) NOT NULL DEFAULT 0,
categoria ENUM('Insumo', 'Venda'),
criado_em DATETIME DEFAULT CURRENT_TIMESTAMP,
alterado_em DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

INSERT INTO produtos (nome, descricao, validade, ativo, valor_unitario, categoria)
VALUES
('Arroz Integral 1kg', 'Pacote de arroz integral', '2026-12-31', 1, 12.50, 'Venda'),
('Feijão Preto 1kg', 'Pacote de feijão preto', '2026-11-30', 1, 9.90, 'Venda'),
('Óleo de Soja 900ml', 'Óleo vegetal refinado', '2027-02-18', 1, 7.40, 'Insumo'),
('Detergente Líquido 500ml', 'Detergente para louças', '2028-12-31', 1, 4.20, 'Venda'),
('Sabão em Pó 1kg', 'Sabão em pó para roupas', '2028-08-15', 1, 12.00, 'Venda'),
('Amaciante 2L', 'Amaciante concentrado', '2028-09-20', 1, 10.50, 'Venda'),
('Leite Integral 1L', 'Leite fresco integral', '2026-04-10', 1, 4.80, 'Venda'),
('Suco de Laranja 1L', 'Suco natural de laranja', '2026-05-20', 1, 6.50, 'Venda'),
('Café Torrado 250g', 'Café em pó premium', '2027-01-10', 1, 15.30, 'Insumo'),
('Açúcar Cristal 1kg', 'Açúcar refinado', '2026-09-25', 1, 3.20, 'Venda'),
('Farinha de Trigo 1kg', 'Farinha branca refinada', '2026-10-10', 1, 6.50, 'Venda'),
('Fermento Biológico 100g', 'Fermento para pães', '2026-07-01', 1, 4.20, 'Insumo'),
('Chocolate em Pó 500g', NULL, '2027-01-15', 1, 12.90, 'Insumo'),
('Leite Condensado', 'Lata de leite condensado', NULL, 1, 7.80, 'Venda'),
('Creme de Leite', NULL, NULL, 1, 5.20, 'Venda'),
('Margarina 500g', 'Margarina culinária', '2026-09-30', 0, 6.40, 'Insumo'),
('Café Premium 500g', 'Café torrado e moído', '2027-03-10', 1, 18.50, 'Venda'),
('Essência de Baunilha', 'Essência para confeitaria', NULL, 1, 9.90, 'Insumo'),
('Corante Alimentício', NULL, NULL, 1, 3.70, 'Insumo'),
('Biscoito Amanteigado', 'Biscoito doce', '2026-11-05', 1, 8.30, 'Venda'),
('Refrigerante Cola 2L', 'Bebida gaseificada', '2026-06-20', 1, 9.50, 'Venda'),
('Água Mineral 500ml', NULL, NULL, 1, 2.80, 'Venda'),
('Embalagem Plástica', 'Pacote com 100 unidades', NULL, 1, 15.00, 'Insumo'),
('Caixa de Papelão', NULL, NULL, 1, 4.90, 'Insumo'),
('Molho de Tomate', 'Molho pronto', '2027-02-28', 1, 4.60, 'Venda'),
('Queijo Ralado 100g', NULL, '2026-08-15', 1, 7.10, 'Venda'),
('Doce de Leite', 'Doce cremoso', NULL, 1, 10.20, 'Venda'),
('Papel Alumínio', NULL, NULL, 1, 6.80, 'Insumo'),
('Filme PVC', 'Plástico para alimentos', NULL, 1, 5.90, 'Insumo'),
('Granulado Chocolate', 'Granulado para confeitaria', '2027-04-01', 1, 11.40, 'Insumo');

UPDATE produtos SET 
	descricao = 'Importado da China!'
WHERE id_produto = 1;

SELECT * FROM produtos;

DELETE FROM PRODUTOS WHERE id_produto = 3;

UPDATE produtos 
SET ativo = 0
WHERE ativo = 1 AND id_produto > 0;
