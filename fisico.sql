create table editora (
    id serial primary key,
    nome varchar(100) not null,
    site varchar(100)
);

create table autor (
    id serial primary key,
    nome varchar(100) not null,
    biografia text,
    nacionalidade varchar(50)
);

create table livro (
    id serial primary key,
    titulo varchar(150) not null,
    preco decimal(10,2) not null,
    estoque_atual int default 0,
    categoria varchar(50),
    id_editora int references editora(id)
);

create table detalhes_livro (
    id serial primary key,
    isbn varchar(20) unique not null,
    numero_paginas int,
    peso_gramas decimal(10,2),
    ano_publicacao int,
    id_livro int unique references livro(id) on delete cascade
);

create table livro_autor (
    id_livro int references livro(id),
    id_autor int references autor(id),
    primary key (id_livro, id_autor)
);

create table cliente (
    id serial primary key,
    nome varchar(100) not null,
    email varchar(100) unique not null,
    rua varchar(150),
    numero varchar(10),
    bairro varchar(50),
    cidade varchar(100),
    estado char(2),
    cep varchar(10),
    data_cadastro date default current_date
);

create table telefone_cliente (
    id serial primary key,
    numero varchar(20) not null,
    tipo varchar(10),
    id_cliente int references cliente(id) on delete cascade
);

create table pedido (
    id serial primary key,
    data_pedido timestamp default now(),
    status varchar(20) check (status in ('pendente', 'pago', 'enviado', 'cancelado')),
    id_cliente int references cliente(id)
);

create table item_pedido (
    id serial primary key,
    id_pedido int references pedido(id) on delete cascade,
    id_livro int references livro(id),
    quantidade int not null,
    preco_unitario decimal(10,2) not null
);