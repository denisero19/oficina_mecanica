create database if not exists oficina_mecanica;
use oficina_mecanica;

create table cliente (
    idCliente int auto_increment,
    nome varchar(55) not null,
    nomeMeio varchar(3),
    sobrenome varchar(55) not null,
    CPF char(11) not null,
    endereco varchar(255),
    telefone char(15),
    email varchar(45),
    primary key (idCliente),
    unique (CPF)
);

create table automovel (
    idAutomovel int auto_increment,
    numeroPlaca char(10) not null,
    modelo varchar(45),
    cor varchar(25),
    anoFabricacao char(4),
    primary key (idAutomovel)
);

create table pagamento (
    idPagamento int auto_increment,
    tipoPagamento enum('Dinheiro','CartaoCredito','CartaoDebito','Pix','Transferencia') not null,
    primary key (idPagamento)
);

create table servico (
    idServico int auto_increment,
    codigo varchar(45),
    descricao varchar(45),
    valorMaoObra decimal(10,2),
    primary key (idServico)
);

create table peca (
    idPeca int auto_increment,
    codigo varchar(45),
    descricao varchar(45),
    valorUnitario decimal(10,2),
    primary key (idPeca)
);

create table ordem_servico (
    idOrdemServico int auto_increment,
    razaoSocialOficina varchar(70),
    enderecoOficina varchar(255),
    telefone char(11),
    numeroOS varchar(45) unique,
    dataEmissao date,
    tecnicoResponsavel varchar(45),
    quantidadePecas int,
    valorUnitario decimal(10,2),
    valorTotal decimal(10,2),
    dataEntrega date,
    idCliente int,
    idAutomovel int,
    idPagamento int,
    primary key (idOrdemServico),
    foreign key (idCliente) references cliente(idCliente),
    foreign key (idAutomovel) references automovel(idAutomovel),
    foreign key (idPagamento) references pagamento(idPagamento)
);

create table item_servico (
    idItemServico int auto_increment,
    idOrdemServico int,
    idServico int,
    primary key (idItemServico),
    foreign key (idOrdemServico) references ordem_servico(idOrdemServico),
    foreign key (idServico) references servico(idServico)
);

create table item_peca (
    idItemPeca int auto_increment,
    idOrdemServico int,
    idPeca int,
    quantidade int not null,
    primary key (idItemPeca),
    foreign key (idOrdemServico) references ordem_servico(idOrdemServico),
    foreign key (idPeca) references peca(idPeca)
);

create table equipe_mecanicos (
    idEquipeMecanicos int auto_increment,
    nome varchar(45),
    idOrdemServico int,
    primary key (idEquipeMecanicos),
    foreign key (idOrdemServico) references ordem_servico(idOrdemServico)
);

create table mecanico (
    idMecanico int auto_increment,
    codigo varchar(45),
    nome varchar(45),
    especialidade varchar(45),
    idEquipeMecanicos int,
    primary key (idMecanico),
    foreign key (idEquipeMecanicos) references equipe_mecanicos(idEquipeMecanicos)
);

create table conserto (
    idConserto int auto_increment,
    idEquipeMecanicos int,
    idMecanico int,
    idOrdemServico int,
    primary key (idConserto),
    foreign key (idEquipeMecanicos) references equipe_mecanicos(idEquipeMecanicos),
    foreign key (idMecanico) references mecanico(idMecanico),
    foreign key (idOrdemServico) references ordem_servico(idOrdemServico)
);

create table revisao_periodica (
    idRevisaoPeriodica int auto_increment,
    idEquipeMecanicos int,
    idMecanico int,
    idOrdemServico int,
    primary key (idRevisaoPeriodica),
    foreign key (idEquipeMecanicos) references equipe_mecanicos(idEquipeMecanicos),
    foreign key (idMecanico) references mecanico(idMecanico),
    foreign key (idOrdemServico) references ordem_servico(idOrdemServico)
);

insert into cliente (nome, nomeMeio, sobrenome, CPF, endereco, telefone, email) values
	('João', 'da', 'Silva', '12345678901', 'Rua das Flores, 123 - São Paulo/SP', '11987654321', 'joao.silva@email.com'),
	('Maria', NULL, 'Oliveira', '23456789012', 'Av. Paulista, 456 - São Paulo/SP', '11976543210', 'maria.oliveira@email.com'),
	('Carlos', NULL, 'Souza', '34567890123', 'Rua Bela Vista, 789 - Campinas/SP', '19991234567', 'carlos.souza@email.com'),
	('Ana', NULL, 'Pereira', '45678901234', 'Rua Central, 321 - Guarulhos/SP', '11999887766', 'ana.pereira@email.com'),
	('Fernando', NULL, 'Almeida', '56789012345', 'Av. Brasil, 654 - Santo André/SP', '11988776655', 'fernando.almeida@email.com'),
	('Juliana', NULL, 'Costa', '67890123456', 'Rua das Laranjeiras, 147 - Osasco/SP', '11977665544', 'juliana.costa@email.com'),
	('Ricardo', NULL, 'Ferreira', '78901234567', 'Av. Liberdade, 258 - São Bernardo/SP', '11966554433', 'ricardo.ferreira@email.com'),
	('Patrícia', NULL, 'Mendes', '89012345678', 'Rua do Comércio, 369 - Mauá/SP', '11955443322', 'patricia.mendes@email.com'),
	('Gabriel', NULL, 'Ramos', '90123456789', 'Av. Getúlio Vargas, 741 - Diadema/SP', '11944332211', 'gabriel.ramos@email.com'),
	('Beatriz', NULL, 'Cardoso', '01234567890', 'Rua XV de Novembro, 852 - São Caetano/SP', '11933221100', 'beatriz.cardoso@email.com');
    
SELECT * FROM cliente;

insert into automovel (numeroPlaca, modelo, cor, anoFabricacao) values
	('ABC1D23', 'Fiat Uno', 'Branco', '2010'),
	('BCD2E34', 'VW Gol', 'Prata', '2015'),
	('CDE3F45', 'Chevrolet Onix', 'Preto', '2018'),
	('DEF4G56', 'Ford Ka', 'Vermelho', '2014'),
	('EFG5H67', 'Honda Civic', 'Azul', '2020'),
	('FGH6I78', 'Toyota Corolla', 'Cinza', '2019'),
	('GHI7J89', 'Renault Sandero', 'Branco', '2013'),
	('HIJ8K90', 'Hyundai HB20', 'Prata', '2021'),
	('IJK9L01', 'Nissan Versa', 'Preto', '2017'),
	('JKL0M12', 'Peugeot 208', 'Azul', '2016');

 SELECT * FROM automovel;
 
 insert into pagamento (tipoPagamento) values
	('Dinheiro'),
	('CartaoCredito'),
	('CartaoDebito'),
	('Pix'),
	('Transferencia');

 SELECT * FROM pagamento;
 
 insert into servico (codigo, descricao, valorMaoObra) values
	('S001', 'Troca de Óleo', 100.00),
	('S002', 'Alinhamento e Balanceamento', 150.00),
	('S003', 'Revisão Completa', 500.00),
	('S004', 'Troca de Pastilha de Freio', 200.00),
	('S005', 'Substituição de Embreagem', 800.00);

SELECT * FROM servico;

insert into peca (codigo, descricao, valorUnitario) values
	('P001', 'Óleo 5W30', 40.00),
	('P002', 'Filtro de Óleo', 25.00),
	('P003', 'Pastilha de Freio', 150.00),
	('P004', 'Disco de Freio', 300.00),
	('P005', 'Embreagem Completa', 900.00),
	('P006', 'Pneu Aro 15', 400.00),
	('P007', 'Filtro de Ar', 35.00),
	('P008', 'Bateria 60Ah', 450.00);

SELECT * FROM peca;

insert into ordem_servico 
(razaoSocialOficina, enderecoOficina, telefone, numeroOS, dataEmissao, tecnicoResponsavel, quantidadePecas, valorUnitario, valorTotal, dataEntrega, idCliente, idAutomovel, idPagamento)
values
	('Oficina São Paulo LTDA', 'Av. dos Mecânicos, 1000 - São Paulo/SP', '1133224455', 'OS001', '2025-08-01', 'Marcos Silva', 2, 40.00, 180.00, '2025-08-02', 1, 1, 1),
	('Oficina São Paulo LTDA', 'Av. dos Mecânicos, 1000 - São Paulo/SP', '1133224455', 'OS002', '2025-08-03', 'Pedro Gomes', 4, 150.00, 350.00, '2025-08-04', 2, 2, 2),
	('Oficina São Paulo LTDA', 'Av. dos Mecânicos, 1000 - São Paulo/SP', '1133224455', 'OS003', '2025-08-05', 'João Faria', 6, 300.00, 800.00, '2025-08-06', 3, 3, 3),
	('Oficina São Paulo LTDA', 'Av. dos Mecânicos, 1000 - São Paulo/SP', '1133224455', 'OS004', '2025-08-07', 'Carlos Lima', 2, 200.00, 400.00, '2025-08-08', 4, 4, 4),
	('Oficina São Paulo LTDA', 'Av. dos Mecânicos, 1000 - São Paulo/SP', '1133224455', 'OS005', '2025-08-09', 'Marcos Silva', 1, 900.00, 1700.00, '2025-08-11', 5, 5, 5),
	('Oficina São Paulo LTDA', 'Av. dos Mecânicos, 1000 - São Paulo/SP', '1133224455', 'OS006', '2025-08-12', 'Pedro Gomes', 3, 400.00, 850.00, '2025-08-13', 6, 6, 1),
	('Oficina São Paulo LTDA', 'Av. dos Mecânicos, 1000 - São Paulo/SP', '1133224455', 'OS007', '2025-08-14', 'João Faria', 2, 150.00, 350.00, '2025-08-15', 7, 7, 2),
	('Oficina São Paulo LTDA', 'Av. dos Mecânicos, 1000 - São Paulo/SP', '1133224455', 'OS008', '2025-08-16', 'Carlos Lima', 4, 200.00, 700.00, '2025-08-18', 8, 8, 3),
	('Oficina São Paulo LTDA', 'Av. dos Mecânicos, 1000 - São Paulo/SP', '1133224455', 'OS009', '2025-08-19', 'Marcos Silva', 1, 450.00, 950.00, '2025-08-20', 9, 9, 4),
	('Oficina São Paulo LTDA', 'Av. dos Mecânicos, 1000 - São Paulo/SP', '1133224455', 'OS010', '2025-08-21', 'Pedro Gomes', 2, 100.00, 250.00, '2025-08-22', 10, 10, 5);

SELECT * FROM ordem_servico;

insert into equipe_mecanicos (nome, idOrdemServico) values
	('Equipe 1', 1),
	('Equipe 2', 2),
	('Equipe 3', 3),
	('Equipe 4', 4),
	('Equipe 5', 5),
	('Equipe 6', 6),
	('Equipe 7', 7),
	('Equipe 8', 8),
	('Equipe 9', 9),
	('Equipe 10', 10);

SELECT * FROM equipe_mecanicos;

insert into mecanico (codigo, nome, especialidade, idEquipeMecanicos) values
	('M001', 'José Mecânico', 'Motor', 1),
	('M002', 'Carlos Mecânico', 'Freios', 2),
	('M003', 'Paulo Mecânico', 'Suspensão', 3),
	('M004', 'Roberto Mecânico', 'Elétrica', 4),
	('M005', 'André Mecânico', 'Embreagem', 5),
	('M006', 'Marcos Mecânico', 'Pneus', 6),
	('M007', 'Felipe Mecânico', 'Direção', 7),
	('M008', 'Lucas Mecânico', 'Transmissão', 8),
	('M009', 'Rafael Mecânico', 'Arrefecimento', 9),
	('M010', 'Diego Mecânico', 'Revisão Geral', 10);

SELECT * FROM mecanico;

insert into conserto (idEquipeMecanicos, idMecanico, idOrdemServico) values
	(1, 1, 1),
	(2, 2, 2),
	(3, 3, 3),
	(4, 4, 4),
	(5, 5, 5);

SELECT * FROM conserto;

insert into revisao_periodica (idEquipeMecanicos, idMecanico, idOrdemServico) values
	(6, 6, 6),
	(7, 7, 7),
	(8, 8, 8),
	(9, 9, 9),
	(10, 10, 10);

SELECT * FROM revisao_periodica;

-- 1) Qual o valor total de concertos e revisões feitas em Agosto/2025
SELECT COUNT(c.idConserto) AS Quantidade_Consertos,
	   COUNT(r.idRevisaoPeriodica) AS Quantidade_Revisoes,
       SUM(os.valorTotal) AS Valor_Total
	   FROM ordem_servico os
       LEFT JOIN conserto c ON os.idOrdemServico = c.idOrdemServico
       LEFT JOIN revisao_periodica r ON os.idOrdemServico = r.idOrdemServico
	   WHERE MONTH(os.DataEmissao) = 8
       AND YEAR(os.DataEmissao) = 2025;

-- 2) Qual foi a quantidade de revisões e o valor total
SELECT COUNT(r.idRevisaoPeriodica) AS Quantidade_Revisoes,
       SUM(os.valorTotal) AS Valor_Total_Revisoes
	   FROM ordem_servico os
       JOIN revisao_periodica r ON os.idOrdemServico = r.idOrdemServico
	   WHERE MONTH(os.DataEmissao) = 8
       AND YEAR(os.DataEmissao) = 2025;
       
 -- 3) Qual foi a quantidade de consertos e o valor total
SELECT COUNT(c.idConserto) AS Quantidade_Consertos,
	   SUM(os.valorTotal) AS Valor_Total
	   FROM ordem_servico os
	   JOIN conserto c ON os.idOrdemServico = c.idOrdemServico
       WHERE MONTH(os.DataEmissao) = 8
       AND YEAR(os.DataEmissao) = 2025;
 
 -- 4) Qual o serviço mais realizado na oficina?
 SELECT s.descricao AS Servico,
       COUNT(i.idServico) AS Quantidade_Realizada
	   FROM item_servico i
       JOIN servico s ON i.idServico = s.idServico
       GROUP BY s.descricao
       ORDER BY Quantidade_Realizada DESC;
 
 -- 5) Qual foi o cliente que mais gastou na oficina e o valor total pago
SELECT c.nome AS Cliente,
	   SUM(os.valorTotal) AS total_gasto
       FROM ordem_servico os
	   JOIN cliente c ON os.idCliente = c.idCliente
       GROUP BY c.idCliente, c.nome
       ORDER BY total_gasto DESC
       LIMIT 1;

-- 6) Qual mecânico está associado a mais Ordens de Serviço (seja conserto ou revisão)?
SELECT m.nome AS Mecanico, m.especialidade,
       COUNT(m.idMecanico) AS Total_OS_Atendidas
	   FROM mecanico m
	   JOIN (
       SELECT idMecanico FROM conserto
       UNION ALL
       SELECT idMecanico FROM revisao_periodica
	   ) AS servicos_realizados ON m.idMecanico = servicos_realizados.idMecanico
	   GROUP BY m.nome, m.especialidade
	   ORDER BY Total_OS_Atendidas DESC;

-- 7) Qual o faturamento total por tipo de pagamento?
SELECT p.tipoPagamento,
	   SUM(os.valorTotal) AS Faturamento_Total,
       COUNT(os.idOrdemServico) AS Quantidade_OS
	   FROM ordem_servico os
	   JOIN pagamento p ON os.idPagamento = p.idPagamento
	   GROUP BY p.tipoPagamento
	   ORDER BY Faturamento_Total DESC;

-- 8) Listar todas as Ordens de Serviço (com detalhes) de um cliente específico.
SELECT c.nome,
       c.sobrenome,
       os.numeroOS,
       os.dataEmissao,
       a.modelo,
       a.numeroPlaca,
       os.valorTotal,
       os.tecnicoResponsavel
	   FROM ordem_servico os
	   JOIN cliente c ON os.idCliente = c.idCliente
	   JOIN automovel a ON os.idAutomovel = a.idAutomovel
	   WHERE c.nome = 'João' AND c.sobrenome = 'Silva';


-- Quantas peças foram vendidas, quais foram e o valor total de cada
SELECT
    p.descricao AS Peca,
    SUM(ip.quantidade) AS Quantidade_Vendida,
    p.valorUnitario AS Valor_Unitario,
    (SUM(ip.quantidade) * p.valorUnitario) AS Faturamento_Total_Peca
FROM item_peca ip
JOIN peca p ON ip.idPeca = p.idPeca
GROUP BY
    p.descricao,
    p.valorUnitario
ORDER BY
    Faturamento_Total_Peca DESC;
