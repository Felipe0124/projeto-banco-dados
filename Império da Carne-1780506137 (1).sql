CREATE TABLE [Clientes] (
	[id_cliente] int IDENTITY(1,1) NOT NULL UNIQUE,
	[nome] nvarchar(100) NOT NULL,
	[telefone] nvarchar(20) NOT NULL,
	[email] nvarchar(120) NOT NULL,
	[endereco] nvarchar(200) NOT NULL,
	PRIMARY KEY ([id_cliente])
);
CREATE TABLE [PRODUTOS] (
	[id_produto] int IDENTITY(1,1) NOT NULL UNIQUE,
	[id_fabricante] int NOT NULL,
	[nome_produto] nvarchar(100) NOT NULL,
	[descriçao] nvarchar(100) NOT NULL,
	[preço] decimal(10,2) NOT NULL,
	[estoque] int NOT NULL,
	PRIMARY KEY ([id_produto])
);
CREATE TABLE [PEDIDOS] (
	[id_pedido] int IDENTITY(1,1) NOT NULL UNIQUE,
	[id_cliente] int NOT NULL,
	[id_entregador] int NOT NULL,
	[data_pedido] datetime NOT NULL,
	[status] nvarchar(30) NOT NULL,
	[valor_total] decimal(10,2) NOT NULL,
	PRIMARY KEY ([id_pedido])
);
CREATE TABLE [entregadores] (
	[ID_ENTREGADOR] int IDENTITY(1,1) NOT NULL UNIQUE,
	[nome] nvarchar(100) NOT NULL,
	[telefone] nvarchar(20) NOT NULL,
	[veiculo] nvarchar(20) NOT NULL,
	PRIMARY KEY ([ID_ENTREGADOR])
);
CREATE TABLE [ITENS_PEDIDO] (
	[id_item] int IDENTITY(1,1) NOT NULL UNIQUE,
	[id_pedido] int NOT NULL,
	[id_produto] int NOT NULL,
	[quantidade] int NOT NULL,
	[subtotal] decimal(10,2) NOT NULL,
	PRIMARY KEY ([id_item])
);
CREATE TABLE [fabricante] (
	[id_fabricante] int IDENTITY(1,1) NOT NULL UNIQUE,
	[nome_fabricante] nvarchar(100) NOT NULL,
	[telefone] nvarchar(20) NOT NULL,
	[email] nvarchar(100) NOT NULL,
	PRIMARY KEY ([id_fabricante])
);
ALTER TABLE [Clientes] ADD CONSTRAINT [Clientes_fk0] FOREIGN KEY ([id_cliente]) REFERENCES [PEDIDOS]([id_cliente]);
ALTER TABLE [PRODUTOS] ADD CONSTRAINT [PRODUTOS_fk0] FOREIGN KEY ([id_produto]) REFERENCES [ITENS_PEDIDO]([id_produto]);
ALTER TABLE [PEDIDOS] ADD CONSTRAINT [PEDIDOS_fk0] FOREIGN KEY ([id_pedido]) REFERENCES [ITENS_PEDIDO]([id_pedido]);
ALTER TABLE [entregadores] ADD CONSTRAINT [entregadores_fk0] FOREIGN KEY ([ID_ENTREGADOR]) REFERENCES [PEDIDOS]([id_entregador]);
ALTER TABLE [fabricante] ADD CONSTRAINT [fabricante_fk0] FOREIGN KEY ([id_fabricante]) REFERENCES [PRODUTOS]([id_produto]);