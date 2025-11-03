-- Cria a tabela 'marca' com informações básicas
CREATE TABLE marca (
    id INTEGER PRIMARY KEY AUTO_INCREMENT,         -- ID único com incremento automático
    nome VARCHAR(100) NOT NULL UNIQUE,             -- Nome da marca, obrigatório e único
    site VARCHAR(100),                             -- Site da marca
    telefone VARCHAR(15)                           -- Telefone da marca
);

-- Cria a tabela 'produtos' com vínculo à marca
CREATE TABLE produtos (
    id INTEGER PRIMARY KEY AUTO_INCREMENT,         -- ID do produto
    nome VARCHAR(100) NOT NULL,                    -- Nome do produto
    preco DECIMAL(10,2),                           -- Preço com duas casas decimais
    estoque INTEGER,                               -- Quantidade em estoque
    id_marca INTEGER,                              -- Chave estrangeira para a marca
    FOREIGN KEY (id_marca) REFERENCES marca(id)    -- Relacionamento com a tabela 'marca'
);

-- Altera a coluna 'nome' da tabela 'produtos' para 150 caracteres
ALTER TABLE produtos MODIFY COLUMN nome VARCHAR(150);

-- Cria a tabela 'controler' para registrar entradas
CREATE TABLE controler (
    id INTEGER PRIMARY KEY,        -- ID único
    data_entrada DATE              -- Data de entrada
);

-- Remove a tabela 'controler' se ela já existir
DROP TABLE IF EXISTS controler;

-- Cria um índice na coluna 'nome' da tabela 'produtos'
CREATE INDEX idx_produtos_nome ON produtos (nome);

-- Insere marcas fictícias na tabela 'marca'
INSERT INTO marca (nome, site, telefone)
VALUES
  ('TechNova', 'https://www.technova.com', '(11) 99999-1234'),
  ('EcoVida', 'https://www.ecovida.com.br', '(21) 98888-5678'),
  ('AutoPrime', 'https://www.autoprime.com', '(31) 97777-4321'),
  ('CasaBella', 'https://www.casabella.com.br', '(41) 96666-8765'),
  ('FitMax', 'https://www.fitmax.com', '(51) 95555-3456');

-- Insere produtos com referência à marca (id_marca fictício de 1 a 5)
INSERT INTO produtos (nome, preco, estoque, id_marca)
VALUES
  ('Camiseta Básica', 49.90, 100, 1),
  ('Tênis Esportivo', 199.99, 50, 2),
  ('Fone de Ouvido Bluetooth', 89.90, 75, 3),
  ('Mochila Escolar', 129.50, 40, 4),
  ('Relógio Digital', 159.00, 30, 5);

-- Consulta todos os produtos cadastrados
SELECT id, nome  FROM marcas WHERE id > 12;

create TABLE produtos_relogio (
nome varchar(150),
estoque  INTEGER default 0 
); 

INSERT into produto_relogio 
select nome , estoque from produtos WHERE id_marca = 1; 







