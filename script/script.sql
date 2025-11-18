-- ==================================
-- Criar Banco de Dados
-- ==================================
CREATE DATABASE despesa_viagem;
\c despesa_viagem;

-- ==================================
-- Tabelas sem constraints
-- ==================================

CREATE TABLE funcionarios (
    id_funcionario     VARCHAR(10),
    cpf              VARCHAR(11),
    nome              VARCHAR(40) NOT NULL,
    data_nascimento  DATE,
    email             VARCHAR(40),
    senha             VARCHAR(40),
    telefone          VARCHAR(15),
    endereco          VARCHAR(60),
    foto_perfil    VARCHAR(255)
    

);

-- Tabela Viagem
CREATE TABLE viagens (
    id_viagem     VARCHAR(10),
    data_ida       DATE,
    data_volta     DATE,
    objetivo      VARCHAR(500),
    descricao     VARCHAR(500),
    destino       VARCHAR(40),
    id_funcionario VARCHAR(10)
);


-- Tabela Despesa
CREATE TABLE despesas (
    id_despesa        VARCHAR(10),
    tipo_despesa      VARCHAR(40) NOT NULL,
    descricao         VARCHAR(40),
    valor_pago         NUMERIC(10,2) NOT NULL,
    cidade_nota_fiscal  VARCHAR(40),
    data_nota_fiscal    DATE,
    id_viagem VARCHAR(10)
);



-- Tabela Compra
CREATE TABLE compras (
    id_compra   VARCHAR(10),
    descricao      VARCHAR(500) NOT NULL,
    local_c          VARCHAR(40) NOT NULL,
    comissao       NUMERIC(10,2) NOT NULL,
    data_compra     DATE,
    id_viagem       VARCHAR(10),
    id_produto      VARCHAR(10)

);


-- Tabela Produto
CREATE TABLE produtos (
    id_produto  VARCHAR(10),
    nome_produto    VARCHAR(40) NOT NULL,
    quantidade     INT NOT NULL,
    marca_produto   VARCHAR(40),
    data_compra     DATE,
    preco          NUMERIC(10,2) NOT NULL,
    loja   VARCHAR(40) NOT NULL,
    id_tipo_p        VARCHAR(10)
);


-- Tabela Tipo
CREATE TABLE tipos_produtos (
    id_tipo_p VARCHAR(10),
    nome_tipo VARCHAR(40) NOT NULL
);


                         -- primary keys
ALTER TABLE funcionarios ADD CONSTRAINT pk_funcionarios PRIMARY KEY (id_funcionario);
ALTER TABLE viagens ADD CONSTRAINT pk_viagens PRIMARY KEY (id_viagem);
ALTER TABLE despesas ADD CONSTRAINT pk_despesas PRIMARY KEY (id_despesa);
ALTER TABLE compras ADD CONSTRAINT pk_compras PRIMARY KEY (id_compra);
ALTER TABLE produtos ADD CONSTRAINT pk_produtos PRIMARY KEY (id_produto);
ALTER TABLE tipos_produtos ADD CONSTRAINT pk_tipos_produtos PRIMARY KEY(id_tipo_p);

                            -- UNIQUE
ALTER TABLE funcionarios ADD CONSTRAINT uq_cpf UNIQUE (cpf);
ALTER TABLE funcionarios ADD CONSTRAINT uq_email UNIQUE (email);


                              -- FKs
ALTER TABLE viagens
    ADD CONSTRAINT fk_funcionarios FOREIGN KEY (id_funcionario) REFERENCES funcionarios (id_funcionario) ON DELETE RESTRICT;

ALTER TABLE despesas
ADD CONSTRAINT fk_viagens FOREIGN KEY (id_viagem) REFERENCES viagens (id_viagem) ON DELETE RESTRICT;


ALTER TABLE compras
    ADD CONSTRAINT fk_viagens_compras FOREIGN KEY (id_viagem) REFERENCES viagens (id_viagem) ON DELETE RESTRICT;

ALTER TABLE compras
    ADD CONSTRAINT fk_produtos_compras FOREIGN KEY (id_produto) REFERENCES produtos (id_produto) ON DELETE CASCADE;

ALTER TABLE produtos
    ADD CONSTRAINT fk_tipo_p FOREIGN KEY (id_tipo_p) REFERENCES  tipos_produtos (id_tipo_p) ON DELETE RESTRICT ;

               -- Inserir Funcionarios
INSERT INTO funcionarios(id_funcionario,cpf,nome,data_nascimento,email,senha,telefone,endereco,foto_perfil) VALUES
('F001','69935490029','Jean Leite','1990-01-15','func1@empresa.com','senha123','(49)994330466','Rua Exemplo 1','/imagens/func1.jpg'),
('F002','11440051734','Jackes Jair','1991-02-15','func2@empresa.com','senha123','(49)990319060','Rua Exemplo 2','/imagens/func2.jpg'),
('F003','47291360077','Ana Nunes','1992-03-15','func3@empresa.com','senha123','(49)990827426','Rua Exemplo 3','/imagens/func3.jpg'),
('F004','63976426868','Carol Pierre','1993-04-15','func4@empresa.com','senha123','(49)992789785','Rua Exemplo 4','/imagens/func4.jpg'),
('F005','69026203560','Joseph Gutemberd','1994-05-15','func5@empresa.com','senha123','(49)998347342','Rua Exemplo 5','/imagens/func5.jpg'),
('F006','47615553620','Arthur Point','1995-06-15','func6@empresa.com','senha123','(49)997324198','Rua Exemplo 6','/imagens/func6.jpg'),
('F007','61671991506','Max da Silva','1996-07-15','func7@empresa.com','senha123','(49)997789227','Rua Exemplo 7','/imagens/func7.jpg'),
('F008','61094425492','Stefane dos Santos','1997-08-15','func8@empresa.com','senha123','(49)992537829','Rua Exemplo 8','/imagens/func8.jpg'),
('F009','81219479051','Jenny Dorvilma','1998-09-15','func9@empresa.com','senha123','(49)996189998','Rua Exemplo 9','/imagens/func9.jpg'),
('F010','91113548250','Sara Dore','1999-10-15','func10@empresa.com','senha123','(49)996041682','Rua Exemplo 10','/imagens/func10.jpg');


-- Inserir Viagens
INSERT INTO viagens(id_viagem,data_ida,data_volta,objetivo,descricao,destino,id_funcionario) VALUES
('V001','2024-01-10','2024-01-12','Feira de negócios','Participação em evento internacional','São Paulo','F001'),
('V002','2024-01-12','2024-01-14','Reunião estratégica','Visita a parceiros comerciais','Florianópolis','F002'),
('V003','2024-01-15','2024-01-17','Treinamento','Capacitação de equipe','Porto Alegre','F003'),
('V004','2024-01-18','2024-01-19','Evento de tecnologia','Workshop sobre IA','Blumenau','F004'),
('V005','2024-01-20','2024-01-21','Pesquisa de mercado','Avaliação de produtos','Curitiba','F005'),
('V006','2024-01-23','2024-01-25','Negociação','Reunião com investidores','São Paulo','F006'),
('V007','2024-01-25','2024-01-27','Conferência','Participação em palestras','Joinville','F007'),
('V008','2024-01-28','2024-01-30','Visita técnica','Análise de produção','Rio de Janeiro','F008'),
('V009','2024-02-01','2024-02-03','Planejamento','Revisão de metas','Lages','F009'),
('V010','2024-02-05','2024-02-07','Inspeção','Controle de qualidade','Criciúma','F010'),
('V011','2024-02-10','2024-02-12','Treinamento interno','Curso sobre PostgreSQL','Chapecó','F001'),
('V012','2024-02-13','2024-02-15','Evento de inovação','Participação em feira','Florianópolis','F003');



-- Inserir Tipos
INSERT INTO tipos_produtos (id_tipo_p,nome_tipo) VALUES
('T01','Vestuario'),('T02','Cosmetico');


-- Inserir Despesas
INSERT INTO despesas(id_despesa,tipo_despesa,descricao,valor_pago,cidade_nota_fiscal,data_nota_fiscal,id_viagem) VALUES
('D001','Transporte','Taxi aeroporto',120.50,'Chapecó','2024-01-10','V001'),
('D002','Alimentação','Jantar executivo',85.90,'Florianópolis','2024-01-12','V002'),
('D003','Hospedagem','Hotel 3 estrelas',320.00,'Porto Alegre','2024-01-15','V003'),
('D004','Aluguel carro','Locadora ABC',240.00,'Blumenau','2024-01-18','V004'),
('D005','Estacionamento','Centro',20.00,'Curitiba','2024-01-20','V005'),
('D006','Alimentação','Almoço com cliente',90.00,'São Paulo','2024-01-23','V006'),
('D007','Hospedagem','Hotel Executivo',350.00,'Joinville','2024-01-25','V007'),
('D008','Transporte','Uber',35.00,'Rio de Janeiro','2024-01-28','V008'),
('D009','Outros','Material escritório',45.00,'Lages','2024-02-01','V009'),
('D010','Alimentação','Refeição noturna',60.00,'Criciúma','2024-02-05','V010');


-- Inserir Produtos
INSERT INTO Produtos(id_produto,nome_produto,quantidade,marca_produto,data_compra,preco,loja,id_tipo_p) VALUES
('P001','Camisa Polo',10,'Marca A','2024-01-10',89.90,'Loja A','T01'),
('P002','Calça Jeans',15,'Marca B','2024-01-12',119.90,'Loja B','T01'),
('P003','Casaco Inverno',5,'Marca C','2024-01-15',249.90,'Loja C','T01'),
('P004','Tênis Corrida',8,'Marca D','2024-01-18',199.90,'Loja D','T01'),
('P005','Vestido Floral',12,'Marca E','2024-01-20',149.90,'Loja E','T01'),
('P006','Sabonete',20,'Marca F','2024-01-23',69.90,'Loja F','T02'),
('P007','creme de pele',14,'Marca G','2024-01-25',99.90,'Loja G','T02'),
('P008','creme facial',7,'Marca H','2024-01-28',179.90,'Loja H','T02'),
('P009','Perfume',30,'Marca I','2024-02-01',19.90,'Loja I','T02'),
('P010','Cinto Couro',9,'Marca J','2024-02-05',59.90,'Loja J','T01');


-- Inserir Compras
INSERT INTO compras(id_compra,descricao,local_c,comissao,data_compra, id_viagem, id_produto) VALUES
('C001','Compra de uniforme','Loja A',10.23,'2024-01-10','V001','P001'),
('C002','Aquisição de calças','Loja B',12.52,'2024-01-12','V002','P002'),
('C003','Casacos para equipe','Loja C',15.55,'2024-01-15','V003','P003'),
('C004','Tênis para funcionários','Loja D',8.82,'2024-01-18','V004','P004'),
('C005','Vestidos promocionais','Loja E',9.35,'2024-01-20','V005','P005'),
('C006','Shorts de verão','Loja F',11.58,'2024-01-23','V006','P006'),
('C007','Blusas para eventos','Loja G',7.85,'2024-01-25','V007','P007'),
('C008','Jaquetas corporativas','Loja H',10.78,'2024-01-28','V008','P008'),
('C009','Meias técnicas','Loja I',5.58,'2024-02-01','V009','P009'),
('C010','Cintos para uniforme','Loja J',6.84,'2024-02-05','V010','P010');