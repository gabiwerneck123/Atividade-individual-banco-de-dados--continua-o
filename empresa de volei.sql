create database empresa_volei

create table atleta(
	atleta_id serial primary key ,
	nome varchar (50) not null,
	cpf char (14) unique,
	data_nascimento date, 
	posicao varchar (30) not null,
	altura numeric (4,2),
	peso numeric (5,2),
	telefone char (12),
	email varchar (50)
);


create table treinador(
    treinador_id serial primary key,
    nome varchar(80) not null,
    cpf char(14) unique,
    especialidade varchar(50), 
    telefone varchar(20),
    email varchar(80)
);



create table time (
    time_id serial primary key,
    nome_time varchar(50) not null,
    categoria varchar(30), 
    treinador_id int,
    foreign key (treinador_id) references treinador (treinador_id)
);



create table time_atleta (
    time_atleta serial primary key,
	time_id int,
    foreign key (time_id) references time (time_id),
    atleta_id int,
    foreign key (atleta_id) references atleta (atleta_id)
);

create table treino (
    treino_id serial primary key,
    time_id int,
    data_treino timestamp not null,
    local varchar(80),
    descricao text,
    foreign key (time_id) references time (time_id)
);

create table jogo (
    jogo_id serial primary key,
    campeonato varchar(80),
    data_jogo timestamp not null,
    local varchar(80),
    time_casa int,
    time_visitante int,
    pontos_casa int,
    pontos_visitante int,
    foreign key (time_casa) references time (time_id),
    foreign key (time_visitante) references time (time_id)
);


create table patrocinador (
    patrocinador_id serial primary key,
    nome varchar(80) not null,
    cnpj char(18) unique,
    telefone varchar(20),
    email varchar(80)
);



insert into atleta (nome, cpf, data_nascimento, posicao, altura, peso, telefone, email)
values
('João Silva', '111.222.333-44', '2000-05-12', 'Levantador', 1.85, 75.5, '11999990001', 'joao.silva@email.com'),
('Carlos Mendes', '222.333.444-55', '1999-08-20', 'Oposto', 1.92, 80.2, '11999990002', 'carlos.mendes@email.com'),
('Rafael Souza', '333.444.555-66', '2002-03-17', 'Central', 2.01, 89.0, '11999990003', 'rafael.souza@email.com'),
('Pedro Lima', '444.555.666-77', '2001-07-10', 'Ponteiro', 1.88, 78.3, '11999990004', 'pedro.lima@email.com'),
('Lucas Rocha', '555.666.777-88', '1998-12-01', 'Líbero', 1.76, 70.0, '11999990005', 'lucas.rocha@email.com'),
('Gustavo Alves', '666.777.888-99', '2000-09-22', 'Central', 2.03, 92.5, '11999990006', 'gustavo.alves@email.com'),
('André Ferreira', '777.888.999-00', '1997-11-15', 'Ponteiro', 1.90, 82.1, '11999990007', 'andre.ferreira@email.com'),
('Felipe Torres', '888.999.000-11', '2003-06-25', 'Oposto', 1.95, 85.7, '11999990008', 'felipe.torres@email.com'),
('Thiago Santos', '999.000.111-22', '1996-04-18', 'Levantador', 1.83, 74.9, '11999990009', 'thiago.santos@email.com'),
('Ricardo Gomes', '000.111.222-33', '2004-02-11', 'Líbero', 1.75, 69.3, '11999990010', 'ricardo.gomes@email.com');


insert into treinador (nome, cpf, especialidade, telefone, email)
values
('Marcos Oliveira', '123.456.789-01', 'Técnico Principal', '11988880001', 'marcos.oliveira@email.com'),
('Fernanda Costa', '234.567.890-12', 'Auxiliar Técnico', '11988880002', 'fernanda.costa@email.com'),
('Roberto Lima', '345.678.901-23', 'Preparador Físico', '11988880003', 'roberto.lima@email.com'),
('Patrícia Silva', '456.789.012-34', 'Psicóloga Esportiva', '11988880004', 'patricia.silva@email.com'),
('Daniel Souza', '567.890.123-45', 'Técnico Principal', '11988880005', 'daniel.souza@email.com'),
('Carla Mendes', '678.901.234-56', 'Auxiliar Técnico', '11988880006', 'carla.mendes@email.com'),
('Renato Torres', '789.012.345-67', 'Preparador Físico', '11988880007', 'renato.torres@email.com'),
('Juliana Rocha', '890.123.456-78', 'Psicóloga Esportiva', '11988880008', 'juliana.rocha@email.com'),
('Eduardo Ramos', '901.234.567-89', 'Técnico Principal', '11988880009', 'eduardo.ramos@email.com'),
('Sofia Martins', '012.345.678-90', 'Auxiliar Técnico', '11988880010', 'sofia.martins@email.com');



insert into time  (nome_time, categoria, treinador_id)
values
('Vôlei Taubaté', 'Adulto Masculino', 1),
('Sesi Vôlei', 'Adulto Feminino', 2),
('Minas Tênis Clube', 'Sub-17 Masculino', 3),
('Praia Clube', 'Adulto Feminino', 4),
('Flamengo Vôlei', 'Sub-15 Feminino', 5),
('Pinheiros', 'Adulto Masculino', 6),
('Corinthians Vôlei', 'Sub-17 Feminino', 7),
('São Paulo Vôlei', 'Adulto Masculino', 8),
('Cruzeiro Vôlei', 'Adulto Masculino', 9),
('Grêmio Náutico União', 'Sub-15 Masculino', 10);


insert into time_atleta(time_id, atleta_id) 
values
(1,1), (1,2), (1,3), (1,4), (1,5),
(2,6), (2,7), (2,8), (2,9), (2,10),
(3,1), (3,6), (3,7), (4,2), (4,8),
(5,3), (5,4), (6,9), (7,10), (8,5);


insert into treino (time_id, data_treino, local, descricao)
values
(1, '2025-08-01 18:00:00', 'Ginásio Taubaté', 'Treino de fundamentos'),
(1, '2025-08-03 18:00:00', 'Ginásio Taubaté', 'Treino tático'),
(2, '2025-08-02 19:00:00', 'Ginásio SESI', 'Treino físico'),
(2, '2025-08-04 19:00:00', 'Ginásio SESI', 'Treino de defesa'),
(3, '2025-08-01 17:00:00', 'Minas Arena', 'Treino de saque'),
(3, '2025-08-05 17:00:00', 'Minas Arena', 'Treino coletivo'),
(4, '2025-08-02 20:00:00', 'Arena Praia Clube', 'Treino ofensivo'),
(5, '2025-08-06 18:30:00', 'Ginásio Flamengo', 'Treino técnico'),
(6, '2025-08-07 18:00:00', 'Arena Pinheiros', 'Treino tático'),
(7, '2025-08-08 18:00:00', 'Ginásio Corinthians', 'Treino físico');


insert into jogo (campeonato, data_jogo, local, time_casa, time_visitante, pontos_casa, pontos_visitante)
values
('Superliga 2025', '2025-08-10 20:00:00', 'Ginásio Taubaté', 1, 2, 3, 2),
('Superliga 2025', '2025-08-12 19:00:00', 'Minas Arena', 3, 4, 2, 3),
('Copa Brasil 2025', '2025-08-15 18:00:00', 'Arena Praia Clube', 4, 5, 3, 0),
('Superliga 2025', '2025-08-16 20:00:00', 'Arena Pinheiros', 6, 7, 3, 1),
('Copa Brasil 2025', '2025-08-18 19:00:00', 'Arena SESI', 2, 8, 1, 3),
('Superliga 2025', '2025-08-20 20:00:00', 'Arena Cruzeiro', 9, 1, 3, 2),
('Copa Brasil 2025', '2025-08-21 18:30:00', 'Ginásio Corinthians', 7, 10, 2, 3),
('Superliga 2025', '2025-08-23 20:00:00', 'Arena Pinheiros', 6, 9, 0, 3),
('Copa Brasil 2025', '2025-08-25 18:00:00', 'Ginásio Flamengo', 5, 3, 2, 3),
('Superliga 2025', '2025-08-27 19:30:00', 'Arena Praia Clube', 4, 8, 3, 1);


insert into patrocinador (nome, cnpj, telefone, email)
values
('Nike Brasil', '12.345.678/0001-90', '1133330001', 'contato@nike.com'),
('Adidas Brasil', '23.456.789/0001-01', '1133330002', 'contato@adidas.com'),
('Banco do Brasil', '34.567.890/0001-12', '1133330003', 'patrocinio@bb.com'),
('Coca-Cola', '45.678.901/0001-23', '1133330004', 'marketing@cocacola.com'),
('Nestlé', '56.789.012/0001-34', '1133330005', 'parcerias@nestle.com'),
('Gatorade', '67.890.123/0001-45', '1133330006', 'contato@gatorade.com'),
('Asics', '78.901.234/0001-56', '1133330007', 'asics@esporte.com'),
('Unimed', '89.012.345/0001-67', '1133330008', 'unimed@saude.com'),
('Red Bull', '90.123.456/0001-78', '1133330009', 'redbull@energy.com'),
('Caixa Econômica', '01.234.567/0001-89', '1133330010', 'patrocinio@caixa.gov.br');


select nome, posicao,peso,altura from atleta;

select nome,especialidade from treinador;

select data_treino,local from treino;

select * from time_atleta;

select campeonato from jogo;

select nome_time from time;

select nome, cnpj from patrocinador;


select nome, posicao 
from atleta
where nome like 'J%';


explain select nome, posicao 
from atleta
where nome like 'J%';


create index  idx_atleta_nome ON atleta (nome);


explain select nome, posicao 
from atleta
where nome like 'J%';


alter table atleta 
alter column nome TYPE INT USING nome;



alter table time_atleta
alter column time_id TYPE varchar USING time_id; 


create user gabriela with password 'senha123';


 alter default privileges in schema public
grant all privileges on tables to gabriela;


create user joão with password 'senha123';
grant select on atleta to joão;


insert into atleta(nome, posicao) values('Carlos Mendes', 'Oposto');
update atleta set posicao = 'Oposto' where nome = 'Carlos Mendes';
update atleta set posicao = 'Oposto' where nome = 'Carlos Mendes';

create table teste(id serial);
alter table atleta add column altura numeric;




select a.nome, a.posicao, t.nome_time
from atleta a
inner join time_atleta ta on a.atleta_id = ta.atleta_id
inner join time t on ta.time_id = t.time_id;


select a.nome, a.posicao, t.nome_time
from atleta a
left join time_atleta ta on a.atleta_id = ta.atleta_id
left join time t on ta.time_id = t.time_id;


select a.nome, a.posicao, t.nome_time
from atleta a
right join time_atleta ta on a.atleta_id = ta.atleta_id
right join time t on ta.time_id = t.time_id;




select a.nome, a.posicao, t.nome_time
from atleta a
inner join time_atleta ta on a.atleta_id = ta.atleta_id
inner join time t on ta.time_id = t.time_id
where a.posicao = 'Ponteiro';


select a.nome, a.posicao, t.nome_time
from atleta a
left join time_atleta ta on a.atleta_id = ta.atleta_id
left join time t on ta.time_id = t.time_id
where a.posicao = 'Ponteiro';


select a.nome, a.posicao, t.nome_time
from atleta a
right join time_atleta ta on a.atleta_id = ta.atleta_id
right join time t on ta.time_id = t.time_id
where a.posicao = 'Ponteiro';




select t.nome_time, count(a.atleta_id) as total_atletas
from time t
inner join time_atleta ta on t.time_id = ta.time_id
inner join atleta a on ta.atleta_id = a.atleta_id
group by t.nome_time;


select t.nome_time, count(a.atleta_id) as total_atletas
from time t
left join time_atleta ta on t.time_id = ta.time_id
left join atleta a on ta.atleta_id = a.atleta_id
group by t.nome_time;


select t.nome_time, count(a.atleta_id) as total_atletas
from time t
right join time_atleta ta on t.time_id = ta.time_id
right join atleta a on ta.atleta_id = a.atleta_id
group by t.nome_time;




select a.nome, a.posicao, t.nome_time
from atleta a
inner join time_atleta ta on a.atleta_id = ta.atleta_id
inner join time t on ta.time_id = t.time_id;


select a.nome, a.posicao, t.nome_time
from atleta a
left join time_atleta ta on a.atleta_id = ta.atleta_id
left join time t on ta.time_id = t.time_id;


select a.nome, a.posicao, t.nome_time
from atleta a
right join time_atleta ta on a.atleta_id = ta.atleta_id
right join time t on ta.time_id = t.time_id;




alter table atleta
alter column posicao null;


alter table time_atleta
alter column time_id null;


alter table time
alter column nome_time  null;
