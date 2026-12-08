
create table Aluno
(
	ra int identity(1,1) not null,
	cpf varchar(11)not null,
	nome varchar(50)not null,

	constraint pk_Aluno primary key (ra),
	constraint uq_cpf unique (cpf)
)

create table Aluno_fone
(
	ra int,
	fone varchar(11)not null,
	tipo varchar (15) not null

	constraint pk_fone primary key (ra,fone)
	constraint fk_fone foreign key(ra) references Aluno(ra)
)

create table Matricula
(
	ra int not null,
	codigo int identity(1,1) not null,
	ano int not null,
	semestre int not null,
	situacao varchar(15) default 'Ativo'--matricula esta ativa ou inativa

	constraint pk_matricula primary key (ra,ano,semestre),
	constraint uq_matricula unique (codigo),
	constraint fk_matricula foreign key (ra) references Aluno(ra)
)

create table Disciplina
(
	sigla char(6) not null,
	nome varchar(25) not null,
	ementa varchar(2000) not null,
	carga_horaria int not null,

	constraint pk_disciplina primary key (sigla)
)

create table Disciplina_matricula
(	
	id int identity(1,1),
	codigo_matricula int not null,
	sigla_disciplina char(6),
	faltas int,
	presenca int,
	situacao varchar(10) default 'Aprovado',--aprovado ou reprovado
	nota1 numeric(3,1),
	nota2 numeric(3,1),
	sub numeric(3,1),
	media_final numeric(3,1),

	constraint pk_disciplina_matricula primary key (codigo_matricula,sigla_disciplina),
	constraint uq_id unique (id),
	constraint fk_codigo_matricula foreign key (codigo_matricula) references Matricula(codigo),
	constraint fk_sigla_disciplina foreign key (sigla_disciplina) references Disciplina(sigla)
)

INSERT INTO Aluno (cpf, nome)
VALUES
    (12345678910, 'Raul Dalessandro'),
    (10987654321, 'Lázaro Barbosa'),
    (11111111111, 'Daniel Vorcaro');

INSERT INTO Aluno_fone (ra, fone, tipo)
VALUES
    (1, 16999999999, 'celular'),
    (2, 16333333333, 'celular'),
    (3, 16777777777, 'celular');

INSERT INTO Matricula (ra, ano, semestre)
VALUES
    (1, 2026, 1),
    (2, 2026, 1),
    (3, 2026, 2);

INSERT INTO Disciplina (sigla, nome, ementa, carga_horaria)
VALUES
    ('26BD01', 'Banco de dados 1', 'nao sei o que escrever aqui perdao', 100),
    ('26BD02', 'Banco de dados 2', 'nao sei o que escrever aqui perdao', 200),
    ('26SO01', 'Sistemas Opereacionais 1', 'nao sei o que escrever aqui perdao', 100),
    ('26SO02', 'Sistemas Opereacionais 2', 'nao sei o que escrever aqui perdao', 200),
    ('26IN01', 'Ingles 1', 'nao sei o que escrever aqui perdao', 100),
    ('26IN02', 'Ingles 2', 'nao sei o que escrever aqui perdao', 200),
    ('26DS01', 'Desenvolvimento Seguro', 'nao sei o que escrever aqui perdao', 300);

INSERT INTO Disciplina_matricula (codigo_matricula, sigla_disciplina, faltas, presenca, nota1, nota2, media_final)
VALUES
    (1, '26BD01', 0, 80, 8.5, 3.5, 6),
    (1, '26SO01', 40, 40, 2.5, 1.5, 2),
    (1, '26IN01', 30, 50, 6.5, 6.5, 6.5),
    (2, '26BD02', 0, 80, 8.5, 3.5, 6),
    (2, '26SO02', 40, 40, 2.5, 1.5, 2),
    (2, '26IN02', 30, 50, 6.5, 6.5, 6.5),
    (3, '26BD01', 0, 80, 8.5, 3.5, 6),
    (3, '26SO02', 10, 70, 2.5, 1.5, 2),
    (3, '26DS01', 20, 60, 5, 5, 5);

select * from Aluno 
select * from Aluno_fone
select * from Matricula
select * from Disciplina_matricula
select * from Disciplina

select  a.ra, 
		a.nome,
		a.cpf,
		m.codigo,
		m.ano,
		m.semestre,
		m.situacao,
		dm.sigla_disciplina,
		d.nome,
		d.carga_horaria,
		dm.faltas,
		dm.presenca,
		dm.nota1,
		dm.nota2,
		dm.sub,
		dm.media_final,
		dm.situacao
	from aluno as a
join Matricula as m on a.ra = m.ra
join Disciplina_matricula as dm on m.codigo = dm.codigo_matricula
join Disciplina as d on dm.sigla_disciplina = d.sigla
