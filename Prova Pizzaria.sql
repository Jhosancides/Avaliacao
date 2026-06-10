
-- TASK 1: Criar o schema e as tabelas

CREATE DATABASE pizzaria;


USE pizzaria;


-- Tabela categoria
CREATE TABLE categoria (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    descricao VARCHAR(100)
);

-- Tabela cliente
CREATE TABLE cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(80) NOT NULL,
    telefone VARCHAR(20),
    email VARCHAR(80),
    cidade VARCHAR(50)
);

-- Tabela endereco (FK para cliente)
CREATE TABLE endereco (
    id_endereco INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    rua VARCHAR(100),
    numero VARCHAR(10),
    bairro VARCHAR(50),
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente)
);

-- Tabela pizza (FK para categoria)
CREATE TABLE pizza (
    id_pizza INT AUTO_INCREMENT PRIMARY KEY,
    id_categoria INT NOT NULL,
    nome VARCHAR(60),
    sabor VARCHAR(80),
    tamanho ENUM('P','M','G') NOT NULL,
    preco DECIMAL(6,2) NOT NULL,
    FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria)
);

-- Tabela pedido (FK para cliente e pizza)
CREATE TABLE pedido (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_pizza INT NOT NULL,
    data DATE NOT NULL,
    qtd INT DEFAULT 1,
    status VARCHAR(30),
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente),
    FOREIGN KEY (id_pizza) REFERENCES pizza(id_pizza)
);





-- TASK 2: Inserir categorias e clientes
INSERT INTO categoria (id_categoria, nome, descricao) VALUES
(1, 'Tradicional', 'Pizzas clássicas do cardápio'),
(2, 'Especial', 'Pizzas premium com ingredientes diferenciados'),
(3, 'Doce', 'Pizzas com recheio doce');

INSERT INTO cliente (id_cliente, nome, telefone, email, cidade) VALUES
(1, 'Ana Souza', '(49)9111-2233', 'ana@email.com', 'Videira'),
(2, 'Bruno Lima', '(49)9444-5566', 'bruno@email.com', 'Caçador'),
(3, 'Carla Melo', '(49)9777-8899', 'carla@email.com', 'Fraiburgo'),
(4, 'Diego Costa', '(49)9000-1122', 'diego@email.com', 'Videira');





-- TASK 3: Inserir endereços e pizzas
INSERT INTO endereco (id_endereco, id_cliente, rua, numero, bairro) VALUES
(1, 1, 'Rua das Flores', '123', 'Centro'),
(2, 2, 'Av. Brasil', '456', 'São Cristóvão'),
(3, 3, 'Rua XV de Novembro', '789', 'Centro'),
(4, 4, 'Rua Tiradentes', '321', 'Vila Nova');

INSERT INTO pizza (id_pizza, id_categoria, nome, sabor, tamanho, preco) VALUES
(1, 1, 'Margherita', 'Queijo e Tomate', 'M', 35.90),
(2, 1, 'Portuguesa', 'Presunto e Ovos', 'G', 49.90),
(3, 2, 'Frango BBQ', 'Frango e Barbecue', 'G', 54.90),
(4, 3, 'Chocolate', 'Nutella e Morango', 'M', 42.00);







-- TASK 4: Inserir pedidos
INSERT INTO pedido (id_pedido, id_cliente, id_pizza, data, qtd, status) VALUES
(1, 1, 2, '2024-10-01', 1, 'Entregue'),
(2, 2, 1, '2024-10-03', 2, 'Entregue'),
(3, 3, 3, '2024-10-05', 1, 'Aguardando'),
(4, 1, 1, '2024-10-07', 3, 'Em preparo'),
(5, 4, 4, '2024-10-10', 1, 'Aguardando');





-- TASK 5: Consulta clientes de Videira
SELECT nome, email, cidade
FROM cliente
WHERE cidade = 'Videira';







-- TASK 6: JOIN cliente e endereco
SELECT c.nome, e.rua, e.numero, e.bairro
FROM cliente c
INNER JOIN endereco e ON c.id_cliente = e.id_cliente;






-- TASK 7: Total de pedidos
SELECT COUNT(*) AS `total pedidos` FROM pedido;








-- TASK 8: Atualizações
-- a) Atualizar status do pedido id 3 para 'Entregue'
UPDATE pedido SET status = 'Entregue' WHERE id_pedido = 3;

-- b) Adicionar coluna desconto na tabela pedido
ALTER TABLE pedido ADD COLUMN desconto DECIMAL(5,2) DEFAULT 0.00;







-- TASK 9: Criar tabela de log e trigger
CREATE TABLE log_pedidos (
    id_log INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT,
    data_hora DATETIME,
    mensagem VARCHAR(100)
);

DELIMITER //
CREATE TRIGGER trg_log_pedido
AFTER INSERT ON pedido
FOR EACH ROW
BEGIN
    INSERT INTO log_pedidos (id_pedido, data_hora, mensagem)
    VALUES (NEW.id_pedido, NOW(), 'Novo pedido registrado');
END //
DELIMITER ;

-- Teste da trigger (inserir um novo pedido e consultar log)
INSERT INTO pedido (id_cliente, id_pizza, data, qtd, status) VALUES (2, 2, CURDATE(), 1, 'Aguardando');
SELECT * FROM log_pedidos;





-- TASK 10: Criar VIEW e consultar
CREATE VIEW vw_pizzas_cardapio AS
SELECT 
    p.nome AS nome_pizza,
    p.sabor,
    p.tamanho,
    p.preco,
    c.nome AS nome_categoria
FROM pizza p
INNER JOIN categoria c ON p.id_categoria = c.id_categoria;

-- Consultar pizzas da categoria 'Especial'
SELECT * FROM vw_pizzas_cardapio WHERE nome_categoria = 'Especial';

