create table cliente (
id_cliente int auto_increment primary key,
nome VARCHAR(100),
telefone VARCHAR(20),
email VARCHAR(100),
cidade VARCHAR(80));

create table endereco (
id_endereco int auto_increment primary key,
rua VARCHAR(150),
numero VARCHAR(10),
bairro VARCHAR(80),
id_cliente int,
foreign key (id_cliente) references cliente (id_cliente));

create table categoria (
id_categoria int auto_increment primary key,
nome VARCHAR(80),
descricao VARCHAR(200)
);

create table pizza (
id_pizza int auto_increment primary key,
nome VARCHAR(100),
sabor VARCHAR(80),
tamanho VARCHAR(20),
preco DECIMAL(8,2),
id_categoria INT,
foreign key (id_categoria) references categoria (id_categoria));


create table pedido (
id_pedido int auto_increment primary key,
data_pedido DATE,
quantidade INT,
status VARCHAR(30),
id_cliente int,
id_pizza int,
foreign key (id_cliente) references cliente (id_cliente),
foreign key (id_pizza) references pizza (id_pizza));

insert into categoria (nome,descricao) values ("Tradicional","Pizzas clássicas do cardápio"),("Especial","Pizzas premium com ingredientes diferenciados"),("Doce","Pizzas com recheio doce");
insert into cliente(nome,telefone,email,cidade) values ("Ana Souza",'(49)9111-2233',"ana@email.com","Videira") ,("Bruno Lima",'(49)9444-5566',"bruno@email.com","Caçador"),("Carla Melo",'(49)9777-8899',"carla@email.com","Fraiburgo"),("Diego Costa",'(49)9000-1122',"diego@email.com","Videira");
insert into endereco (id_cliente,rua,numero,bairro) values (1,"Rua das Flores",123,"Centro"),(2,"Av. Brasil",456,"São Cristóvão"),(3,"Rua XV de Novembro",789 ,"Centro"),(4,"Rua Tiradentes",321,"Vila Nova");
insert into pedido (id_cliente,id_pizza,data_pedido,quantidade,status) values (1,2,'2024-10-01',1,"Entregue"),(2,1,'2024-10-03',2,"Entregue"),(3,3,'2024-10-05',1,"Aguardando"),(1,1,'2024-10-07',3,"Em preparo"),(4,4,'2024-10-10',1,"Aguardando");
insert into pizza (id_categoria,nome,sabor,tamanho,preco) values (1,"Margherita","Queijo e Tomate","M",35.90),(1,"Portuguesa","Presunto e Ovos","G",49.90),(2,"Frango BBQ","Frango e Barbecue","G",54.90),(3,"Chocolate","Nutella e Morango","M",42.00);

select * from cliente where cidade = 'videira';

select c.nome as cliente,e.rua,e.numero,e.bairro from endereco e inner join cliente c on e.id_cliente = c.id_cliente;


select COUNT(*) AS total_pedidos;

update pedido set status = "entregue" where id_pedido = 3;

alter table pedido add column desconto DECIMAL(5,2) DEFAULT 0.00;



create table log_pedido (
id_log INT AUTO_INCREMENT PRIMARY KEY,
id_pedido INT,
data_hora DATETIME,
mensagem VARCHAR(100));

DELIMITER //
CREATE TRIGGER trg_log_pedido
AFTER INSERT ON pedido
FOR EACH ROW
BEGIN
INSERT INTO log_pedido (id_pedido, data_hora, mensagem)
VALUES (NEW.id_pedido, NOW(), 'Novo pedido registrado');
END //
DELIMITER ;

insert into pedido (id_cliente,id_pizza,data_pedido,quantidade,status) values (2,3,'2026-10-01',2,"Entregue");

SELECT * FROM log_pedido;



create view vw_pizzas_cardapio as
select p.nome,p.sabor,p.tamanho,p.preco as pizza,c.nome as categoria

from pizza p inner join categoria c on p.id_categoria=c.id_categoria;


SELECT * FROM vw_pizzas_cardapio;


