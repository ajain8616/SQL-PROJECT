create database Aru
use Aru
go
create table Blood (id int not null primary key ,blood nvarchar(50) not null ,people nvarchar(50) not null,hospital nvarchar(50),hospital1 nvarchar(50))
create table Receiver(id int not null primary key ,bloodname nvarchar(50) not null ,takerblood nvarchar(50) not null,takername nvarchar(50),phone nvarchar(50),hospital1 nvarchar(50))
create table Giver(id int not null primary key ,bloodname nvarchar(50) not null ,giverblood nvarchar(50)not null,givername nvarchar(50),phone nvarchar(50),hospital1 nvarchar(50))

select*from Blood
select*from Receiver
select*from Giver

insert into Blood(id,blood,people,hospital,hospital1) values (1,'A+',35.8,'A','A1')
insert into Blood(id,blood,people,hospital,hospital1) values (2,'O+',37.4,'B','B1')
insert into Blood(id,blood,people,hospital,hospital1) values (3,'B+',8.5,'C','C1')
insert into Blood(id,blood,people,hospital,hospital1) values (4,'AB+',3.4,'D','D1')
insert into Blood(id,blood,people,hospital,hospital1) values (5,'A-',6.3,'E','E1')
insert into Blood(id,blood,people,hospital,hospital1) values (6,'O-',6.6,'F','F1')
insert into Blood(id,blood,people,hospital,hospital1) values (7,'B-',1.5,'G','G1')
insert into Blood(id,blood,people,hospital,hospital1) values (8,'AB-',0.6,'H','H1')


insert into Receiver(id,bloodname,takerblood,takername,phone,hospital1) values (1,'A+','A+,A-,O+,O-','a',123456789,'A1')
insert into Receiver(id,bloodname,takerblood,takername,phone,hospital1) values (2,'O+',',O+,O-','b',765432189,'A')
insert into Receiver(id,bloodname,takerblood,takername,phone,hospital1) values (3,'B+','B+,B-,O+,O-','c',987654321,'B')
insert into Receiver(id,bloodname,takerblood,takername,phone,hospital1) values (4,'AB+','Everyone','d',78787866562,'B1')
insert into Receiver(id,bloodname,takerblood,takername,phone,hospital1) values (5,'A-','A-,O-','e',7622122121,'C1')
insert into Receiver(id,bloodname,takerblood,takername,phone,hospital1) values (6,'O-','O-','f',674545678,'C')
insert into Receiver(id,bloodname,takerblood,takername,phone,hospital1) values (7,'B-','B-,O-','g',6509876577,'D1')
insert into Receiver(id,bloodname,takerblood,takername,phone,hospital1) values (8,'AB-','AB-,A-,B-,O-','h',567891234,'D')

insert into Giver(id,bloodname,giverblood,givername,phone,hospital1) values (1,'A+','A+,AB+','i',123465789,'A1')
insert into Giver(id,bloodname,giverblood,givername,phone,hospital1) values (2,'O+',',O+,A+,B+,AB+','j',765342189,'A')
insert into Giver(id,bloodname,giverblood,givername,phone,hospital1) values (3,'B+','B+,AB+','k',987645321,'B')
insert into Giver(id,bloodname,giverblood,givername,phone,hospital1) values (4,'AB+','AB+','l',78787854562,'B1')
insert into Giver(id,bloodname,giverblood,givername,phone,hospital1) values (5,'A-','A+,A-,AB+,AB-','m',7622322121,'C1')
insert into Giver(id,bloodname,giverblood,givername,phone,hospital1) values (6,'O-','Everyone','n',674545678,'C')
insert into Giver(id,bloodname,giverblood,givername,phone,hospital1) values (7,'B-','B+,B-,AB+,AB-','o',6506576577,'D1')
insert into Giver(id,bloodname,giverblood,givername,phone,hospital1) values (8,'AB-','AB+,AB-','q',597891234,'D')

update Receiver set  takername='Ram' where id=1
update Receiver set  takername='Abhu' where id=2
update Receiver set  takername='Manu' where id=3
update Receiver set  takername='Abhi' where id=4
update Giver set  givername='Ramu' where id=1
update Giver set  givername='Abhi1' where id=2
update Giver set  givername='Manu1' where id=3
update Giver set  givername='Abhu1' where id=4

select hospital from Blood inner join Receiver on Blood.hospital1=Receiver.hospital1;
select Receiver.hospital1 from Receiver left join Giver on Receiver.hospital1=Giver.hospital1;
select Giver.hospital1 from Giver right join Receiver on Giver.giverblood=Receiver.takerblood;
select Receiver.bloodname,Giver.bloodname from Receiver full join Giver on Receiver.takerblood=Giver.giverblood;
 
delete from Blood where id=1&2;
delete from Receiver where id=1&2;
delete from Giver where id=1&2;

drop table Blood;
drop table Receiver;
drop table Giver;

truncate table Blood;
truncate table Receiver;
truncate table Giver;

