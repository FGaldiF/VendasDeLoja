
-- Criar Banco de Dados
CREATE DATABASE VendasLoja;

USE VendasLoja;

-- Tabela Clientes
CREATE TABLE Clientes (
    ClienteID INT PRIMARY KEY,
    Nome VARCHAR(100),
    Email VARCHAR(100),
    Cidade VARCHAR(50),
    Estado CHAR(2)
);

INSERT INTO Clientes VALUES
(1, 'João Silva', 'joao@email.com', 'São Paulo', 'SP'),
(2, 'Maria Lima', 'maria@email.com', 'Rio de Janeiro', 'RJ'),
(3, 'Carlos Dias', 'carlos@email.com', 'Belo Horizonte', 'MG');

-- Tabela Produtos
CREATE TABLE Produtos (
    ProdutoID INT PRIMARY KEY,
    Nome VARCHAR(100),
    Categoria VARCHAR(50),
    Preco DECIMAL(10,2)
);

INSERT INTO Produtos VALUES
(1, 'Notebook HP', 'Eletrônicos', 3500),
(2, 'Teclado Mecânico', 'Eletrônicos', 450),
(3, 'Cadeira Gamer', 'Móveis', 1200);

-- Tabela Vendas
CREATE TABLE Vendas (
    VendaID INT PRIMARY KEY,
    ClienteID INT,
    ProdutoID INT,
    DataVenda DATE,
    Quantidade INT,
    Total DECIMAL(10,2),
    FOREIGN KEY (ClienteID) REFERENCES Clientes(ClienteID),
    FOREIGN KEY (ProdutoID) REFERENCES Produtos(ProdutoID)
);

INSERT INTO Vendas VALUES
(1, 1, 1, '2025-01-10', 1, 3500),
(2, 2, 2, '2025-01-11', 2, 900),
(3, 3, 3, '2025-01-12', 1, 1200);
