#tabulu izvaidošana
create table firma 
( idFirma int not null auto_increment primary key,  
Nosaukums varchar(45)
); 
   
create table instrumenta_veids 
( idInstrumenta_veids int not null auto_increment primary key,  
Nosaukums varchar(45)
); 

create table instrumenti
( idInstrumenti int not null auto_increment primary key,  
Modelis varchar(45),
Izmers varchar(45),
Cena decimal(6,2),
Krasa tinytext,
Korpusa_virsma tinytext,
Pieejamiba int
); 

create table kategorija
( idkategorija int not null auto_increment primary key,  
Nosaukums varchar(45)
);

create table klients
( idKlients int not null auto_increment primary key,  
Vards varchar(45),
Uzvards varchar(45),
Telefons varchar(12),
Epasts varchar(45),
Pilseta varchar(45),
Iela varchar(45)
);
create table pasutijums
( idPasutijums int not null auto_increment primary key,  
Pasutijuma_nummurs varchar(10),
Pasutijuma_datums date,
Atlaide tinyint(3),
Summa decimal(6,2),
Maksajuma_veids tinyint(3),
Samaksats tinyint(1)
);









   