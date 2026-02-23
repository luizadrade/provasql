create database bd2326;
use bd2326;

-- Questao1
create table categorias(
id int auto_increment primary key,
nome varchar(100) not null
);
   
-- Questao2
  create table clientes(
  id int auto_increment primary key,
  nome varchar(100), 
  email varchar(100),
  cidade varchar(100),
  datacadastro date
  );
  
  -- Questao3
  create table produtos(
  id int auto_increment primary key, 
  nome varchar(100),
  preco decimal(10,2),
  estoque int,
  id_categorias int,
  foreign key(id_categorias) references categorias(id));
  
  -- Questao4
  create table vendedores(
  id int auto_increment primary key,
  nome varchar(100),
  comissao decimal(5,2),
  data_admissao date);
   
   -- Questao5
   create table pedidos(
   id int auto_increment primary key,
   data date,
   id_cliente int,
   id_vendedor int,
   total decimal(10,2),
   foreign key(id_cliente) references clientes (id),
   foreign key (id_vendedor) references vendedores(id));
   
   -- Questão 6: Add coluna telefone
ALTER TABLE clientes ADD telefone VARCHAR(20);

-- Questão 7: Rename coluna comissao
ALTER TABLE vendedores RENAME COLUMN comissao TO percentual_ganho;

-- Questão 8: Insert categorias
INSERT INTO categorias (nome) VALUES
('Hardware'), ('Software'), ('Periféricos'), ('Redes'), ('Acessórios');

-- Questão 9: Insert clientes
INSERT INTO clientes (nome, email, cidade, datacadastro, telefone) VALUES
('Maria Silva','maria@gmail.com','Muriaé','2025-01-10','9999-1111'),
('João Costa','joao@hotmail.com','Cataguases','2025-02-15','9999-2222'),
('Marcos Lima','marcos@outlook.com','Ubá','2025-03-20','9999-3333'),
('Ana Souza','ana@gmail.com','Muriaé','2025-04-01','9999-4444'),
('Lucas Rocha','lucas@gmail.com','Viçosa','2025-05-05','9999-5555'),
('Paula Mendes','paula@outlook.com','Juiz de Fora','2025-06-06','9999-6666'),
('Carlos Silva','carlos@gmail.com','Ubá','2025-07-07','9999-7777'),
('Fernanda Alves','fernanda@gmail.com','Cataguases','2025-08-08','9999-8888'),
('Rafael Pinto','rafael@gmail.com','Muriaé','2025-09-09','9999-9999'),
('Empresa Tech S/A','contato@empresa.com','São Paulo','2025-10-10','8888-0000');

-- Questão 10: Insert produtos
INSERT INTO produtos (nome, preco, estoque, id_categorias) VALUES
('Notebook Gamer',4500,3,1),
('Mouse Gamer',250,10,3),
('Teclado Mecânico',600,4,3),
('Servidor',8000,2,1),
('Windows 11',1200,5,2),
('Roteador',700,6,4),
('SSD 1TB',900,8,1),
('Cabo HDMI',50,20,5),
('Monitor 27"',2200,3,3),
('Placa de Vídeo',5000,5,1);

-- Questão 11: Insert vendedores
INSERT INTO vendedores (nome, percentual_ganho, data_admissao) VALUES
('Pedro Sales',0.10,'2022-01-10'),
('Juliana Moraes',0.12,'2021-03-15'),
('Bruno Teixeira',0.08,'2023-06-20'),
('Renata Lopes',0.11,'2020-11-01'),
('André Martins',0.09,'2024-02-01');

-- Questão 12: Insert pedidos
INSERT INTO pedidos (data, id_cliente, id_vendedor, total) VALUES
('2026-01-05',1,1,4500),
('2026-01-10',2,2,250),
('2026-02-01',3,3,600),
('2026-02-05',4,4,8000),
('2026-02-10',5,5,1200),
('2026-02-12',6,1,700),
('2026-02-13',7,2,900),
('2026-02-14',8,3,50),
('2026-02-15',9,4,2200),
('2026-02-15',10,5,5000);

-- Questão 13: Update aumento 10% Hardware
UPDATE produtos
SET preco = preco * 1.10
WHERE id_categorias= 1;

-- Questão 14: Update email cliente
UPDATE clientes SET email = 'novoemail@gmail.com' WHERE id = 1;

-- Questão 15: Update estoque zero
UPDATE produtos SET estoque = 0 WHERE id = 2;

-- Questão 16: Delete pedido cancelado
DELETE FROM pedidos WHERE id = 8;

-- Questão 17: Delete produtos < 1 real
DELETE FROM produtos WHERE preco < 1;

-- Questão 18: Add cpf vendedores
ALTER TABLE vendedores ADD cpf VARCHAR(14) UNIQUE;

-- Questão 19: Update cidade Muriaé
UPDATE clientes SET cidade = 'Muriaé-MG' WHERE cidade = 'Muriaé';

-- Questão 20: Insert produto caro
INSERT INTO produtos (nome, preco, estoque, id_categorias)
VALUES ('Servidor Enterprise',5000,5,1);

-- Questão 21: Delete vendedor
DELETE FROM vendedores WHERE id = 5;

-- Questão 22: Add observacao pedidos
ALTER TABLE pedidos ADD observacao VARCHAR(255);

-- Questão 23: Create tabela temporária
CREATE TABLE fornecedores_teste (
    id INT PRIMARY KEY,
    nome VARCHAR(100)
);

-- Questão 24: Drop tabela temporária
DROP TABLE fornecedores_teste;

-- Questão 25: Update nome categoria
UPDATE categorias SET nome = 'Componentes Internos' WHERE nome = 'Hardware';

-- Questão 26: Insert cliente Ana Tech
INSERT INTO clientes (nome, datacadastro) VALUES ('Ana Tech', CURDATE());

-- Questão 27: Update comissão fixa
UPDATE vendedores SET percentual_ganho = 0.15;

-- Questão 28: Delete clientes email nulo
DELETE FROM clientes WHERE email IS NULL;

-- Questão 29: Alter tipo coluna total
ALTER TABLE pedidos MODIFY total DECIMAL(15,2);

-- Questão 30: Insert pedido primeiro cliente e último vendedor
INSERT INTO pedidos (data, id_cliente, id_vendedor, total)
VALUES (CURDATE(), 1, 4, 3000);


-- Questão 31: Liste todos os produtos e seus preços
SELECT nome, preco FROM produtos;

-- Questão 32: Produtos que custam mais de R$ 2.000,00
SELECT * FROM produtos WHERE preco > 2000;

-- Questão 33: Clientes cujo nome começa com "M"
SELECT * FROM clientes WHERE nome LIKE 'M%';

-- Questão 34: Pedidos entre 01/01/2026 e 15/02/2026
SELECT * FROM pedidos 
WHERE data BETWEEN '2026-01-01' AND '2026-02-15';

-- Questão 35: Produtos do menor para o maior preço
SELECT * FROM produtos ORDER BY preco ASC;

-- Questão 36: Produtos com estoque < 5 e preço > 500
SELECT * FROM produtos 
WHERE estoque < 5 AND preco > 500;

-- Questão 37: Clientes de Muriaé ou Cataguases
SELECT * FROM clientes 
WHERE cidade LIKE 'Muriaé%' OR cidade = 'Cataguases';

-- Questão 38: Quantidade total de clientes
SELECT COUNT(*) AS total_clientes FROM clientes;

-- Questão 39: Valor total das vendas
SELECT SUM(total) AS total_vendas FROM pedidos;

-- Questão 40: Média de preço dos produtos
SELECT AVG(preco) AS media_preco FROM produtos;

-- Questão 41: Aliases nos campos
SELECT nome AS Nome_Item, preco AS Preco_Venda FROM produtos;

-- Questão 42: Quantidade de clientes por cidade
SELECT cidade, COUNT(*) AS qtd_clientes
FROM clientes
GROUP BY cidade;

-- Questão 43: Produto e sua categoria
SELECT p.nome AS produto, c.nome AS categorias
FROM produtos p
INNER JOIN categorias c ON p.id_categorias = c.id;

-- Questão 44: Pedido e nome do cliente
SELECT pe.id AS pedido, cl.nome AS cliente
FROM pedidos pe
INNER JOIN clientes cl ON pe.id_cliente = cl.id;

-- Questão 45: Vendedor e total das vendas
SELECT v.nome AS vendedor, pe.total
FROM pedidos pe
INNER JOIN vendedores v ON pe.id_vendedor = v.id;

-- Questão 46: Clientes com e-mail @outlook.com
SELECT * FROM clientes 
WHERE email LIKE '%@outlook.com';

-- Questão 47: Quantidade de produtos por categoria
SELECT c.nome AS categorias, COUNT(p.id) AS total_produtos
FROM categorias c
INNER JOIN produtos p ON c.id = p.id_categorias
GROUP BY c.nome;

-- Questão 48: Faturamento total por vendedor
SELECT v.nome AS vendedor, SUM(p.total) AS faturamento
FROM pedidos p
INNER JOIN vendedores v ON p.id_vendedor = v.id
GROUP BY v.nome;

-- Questão 49: Cliente, data do pedido e vendedor
SELECT cl.nome AS cliente, pe.data, v.nome AS vendedor
FROM pedidos pe
INNER JOIN clientes cl ON pe.id_cliente = cl.id
INNER JOIN vendedores v ON pe.id_vendedor = v.id;

-- Questão 50: Vendedores mais antigos
SELECT * FROM vendedores ORDER BY data_admissao ASC;

-- Questão 51: Produtos que não pertencem à categoria ID 1
SELECT * FROM produtos WHERE id_categorias <> 1;

-- Questão 52: Vendedores com comissão entre 10% e 20%
SELECT * FROM vendedores
WHERE percentual_ganho BETWEEN 0.10 AND 0.20;

-- Questão 53: Média das vendas
SELECT AVG(total) AS Media_Faturamento FROM pedidos;

-- Questão 54: Cidades sem repetição
SELECT DISTINCT cidade FROM clientes;

-- Questão 55: Pedidos atendidos por um vendedor específico (ex: ID 1)
SELECT * FROM pedidos WHERE id_vendedor = 1;

-- Questão 56: Valor total investido em estoque
SELECT SUM(preco * estoque) AS investimento_estoque FROM produtos;

-- Questão 57: Cidades com mais clientes (ordem decrescente)
SELECT cidade, COUNT(*) AS total_clientes
FROM clientes
GROUP BY cidade
ORDER BY total_clientes DESC;

-- Questão 58: Pedidos de fevereiro de 2026 acima de R$ 1.000
SELECT * FROM pedidos
WHERE data BETWEEN '2026-02-01' AND '2026-02-28'
AND total > 1000;

-- Questão 59: Pedidos de clientes com "S/A" no nome
SELECT pe.*
FROM pedidos pe
INNER JOIN clientes cl ON pe.id_cliente = cl.id
WHERE cl.nome LIKE '%S/A%';

-- Questão 60: Relatório final completo
SELECT 
    cl.nome AS cliente,
    pr.nome AS produto,
    pr.preco AS valor_produto,
    v.nome AS vendedor
FROM pedidos pe
INNER JOIN clientes cl ON pe.id_cliente = cl.id
INNER JOIN vendedores v ON pe.id_vendedor = v.id
INNER JOIN produtos pr ON pr.id_categorias IS NOT NULL;
   
   
  
  
  
  
  
  
  
  
  
  