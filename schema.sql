-- Criação do Banco de Dados
CREATE DATABASE IF NOT EXISTS ecommerce_dio;
USE ecommerce_dio;

-- Tabela Cliente
CREATE TABLE Cliente (
    idCliente INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(255) NOT NULL,
    Endereco VARCHAR(255) NOT NULL,
    TipoConta ENUM('PF', 'PJ') NOT NULL
);

-- Tabela Especialização Pessoa Física
CREATE TABLE PessoaFisica (
    idPF INT AUTO_INCREMENT PRIMARY KEY,
    idCliente INT NOT NULL,
    CPF VARCHAR(14) NOT NULL UNIQUE,
    RG VARCHAR(20),
    CONSTRAINT fk_pf_cliente FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente) ON DELETE CASCADE
);

-- Tabela Especialização Pessoa Jurídica
CREATE TABLE PessoaJuridica (
    idPJ INT AUTO_INCREMENT PRIMARY KEY,
    idCliente INT NOT NULL,
    CNPJ VARCHAR(18) NOT NULL UNIQUE,
    RazaoSocial VARCHAR(255) NOT NULL,
    CONSTRAINT fk_pj_cliente FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente) ON DELETE CASCADE
);

-- Tabela Pagamento (1 Cliente pode ter N pagamentos)
CREATE TABLE Pagamento (
    idPagamento INT AUTO_INCREMENT PRIMARY KEY,
    idCliente INT NOT NULL,
    TipoPagamento VARCHAR(50) NOT NULL COMMENT 'Cartão de Crédito, Boleto, Pix, etc.',
    Detalhes VARCHAR(255) COMMENT 'Final do cartão ou chave pix',
    CONSTRAINT fk_pagamento_cliente FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente) ON DELETE CASCADE
);

-- Tabela Pedido
CREATE TABLE Pedido (
    idPedido INT AUTO_INCREMENT PRIMARY KEY,
    idCliente INT NOT NULL,
    DataPedido DATETIME DEFAULT CURRENT_TIMESTAMP,
    StatusPedido ENUM('Processando', 'Enviado', 'Entregue', 'Cancelado') DEFAULT 'Processando',
    Frete DECIMAL(10,2) DEFAULT 0.00,
    CONSTRAINT fk_pedido_cliente FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente)
);

-- Tabela Entrega (1 Pedido tem 1 Entrega)
CREATE TABLE Entrega (
    idEntrega INT AUTO_INCREMENT PRIMARY KEY,
    idPedido INT NOT NULL UNIQUE,
    StatusEntrega VARCHAR(50) NOT NULL DEFAULT 'Em separação',
    CodigoRastreio VARCHAR(50) UNIQUE,
    DataPrevista DATE,
    CONSTRAINT fk_entrega_pedido FOREIGN KEY (idPedido) REFERENCES Pedido(idPedido) ON DELETE CASCADE
);

-- Tabela Produto
CREATE TABLE Produto (
    idProduto INT AUTO_INCREMENT PRIMARY KEY,
    Categoria VARCHAR(100),
    Descricao TEXT,
    Valor DECIMAL(10,2) NOT NULL
);

-- Tabela Relacional Item_Pedido
CREATE TABLE Item_Pedido (
    idPedido INT NOT NULL,
    idProduto INT NOT NULL,
    Quantidade INT NOT NULL DEFAULT 1,
    PRIMARY KEY (idPedido, idProduto),
    CONSTRAINT fk_item_pedido FOREIGN KEY (idPedido) REFERENCES Pedido(idPedido),
    CONSTRAINT fk_item_produto FOREIGN KEY (idProduto) REFERENCES Produto(idProduto)
);

-- Tabela Fornecedor
CREATE TABLE Fornecedor (
    idFornecedor INT AUTO_INCREMENT PRIMARY KEY,
    CNPJ VARCHAR(18) NOT NULL UNIQUE,
    RazaoSocial VARCHAR(255) NOT NULL
);

-- Tabela Estoque
CREATE TABLE Estoque (
    idEstoque INT AUTO_INCREMENT PRIMARY KEY,
    Local VARCHAR(255) NOT NULL
);

-- Tabela Relacional Produto_Fornecedor
CREATE TABLE Produto_Fornecedor (
    idProduto INT NOT NULL,
    idFornecedor INT NOT NULL,
    PRIMARY KEY (idProduto, idFornecedor),
    CONSTRAINT fk_pf_produto FOREIGN KEY (idProduto) REFERENCES Produto(idProduto),
    CONSTRAINT fk_pf_fornecedor FOREIGN KEY (idFornecedor) REFERENCES Fornecedor(idFornecedor)
);

-- Tabela Relacional Produto_Estoque
CREATE TABLE Produto_Estoque (
    idProduto INT NOT NULL,
    idEstoque INT NOT NULL,
    Quantidade INT NOT NULL DEFAULT 0,
    PRIMARY KEY (idProduto, idEstoque),
    CONSTRAINT fk_pe_produto FOREIGN KEY (idProduto) REFERENCES Produto(idProduto),
    CONSTRAINT fk_pe_estoque FOREIGN KEY (idEstoque) REFERENCES Estoque(idEstoque)
);
