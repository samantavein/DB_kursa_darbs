-- proceduras
-- 1. case procedura jaunu pasutijumu pievienosanai, kur katrs otrais jaunais pasutijums sanem 20 % atlaidi
-- izveido jaunu pasutijumu ar insert into
-- ja pasutijuma id = para sk => atlaide =20%
-- ja nepara => atlaode = 0%
/*
Drop procedure if exists jauns_pasutijums_ar_atlaidi;
DELIMITER $$ 
Create procedure jauns_pasutijums_ar_atlaidi( idKl int, id_instr int, pas_dat date, idMaks_v int, samaksats varchar(45))
BEGIN
	declare idPas int;
    declare atlaide tinyint(3);
    declare summa decimal(6,2);
    set idPas = null;
    case
    when (select count(*) from pasutijums) % 2 = 0 then
		set atlaide = 20;
    when(select count(*) from pasutijums) % 2 = 1 then 
		set atlaide = 0;
	end case;
	set summa = (select cena from instrumenti where idinstrumenti=id_instr)-
    (atlaide*(select cena from instrumenti where idinstrumenti=id_instr))/100;
    insert into pasutijums values(idPas, idKl, id_instr, pas_dat, atlaide, summa, idMaks_v, samaksats);
    SELECT * FROM pasutijums WHERE idPasutijums=LAST_INSERT_ID();
	
END $$
Delimiter ;
call jauns_pasutijums_ar_atlaidi(1,1,'2023-01-09', 1, '0');
*/
/*
-- 2. procedura atrod visu informāciju par specifisku klientu(pasuitjumi, un klienta info) ievadot id
Drop procedure if exists klienta_info;
DELIMITER $$ 
Create procedure klienta_info(id INT)
BEGIN
	select klients.idKlients, Vards as 'Vārds', Uzvards as 'Uzvārds', Telefons, Epasts, Pilseta as 'Pilsēta', Iela,
    Pasutijuma_datums as 'Pasūtīojuma datums',  Atlaide as 'Atlaide(%)', Summa, Samaksats as 'Vai samaksāts',
    veids as 'Maksājuma veids', K_nosaukums as 'Kategorijas nosaukums',I_nosaukums as 'Instrumenta nosaukums', 
    F_nosaukums as 'Firmas nosaukums', Modelis, Izmers as 'Izmērs', Cena, Krasa as 'Krāsa', Korpusa_virsma as 'Korpusa virsma'   
    from pasutijums, klients, maksajuma_veids, instrumenti, firma, instrumenta_veids, kategorija 
    where klients.idKlients=pasutijums.idKlients
    and pasutijums.idMaksajuma_veids=maksajuma_veids.idMaksajuma_veids
    and pasutijums.idInstrumenti=instrumenti.idinstrumenti 
    and instrumenti.idFirma=firma.idFirma
    and instrumenti.idInstrumenta_veids=instrumenta_veids.idInstrumenta_veids
    and instrumenta_veids.idKategorija=kategorija.idKategorija
    and  klients.idKlients = id;
END $$
Delimiter ;
call klienta_info(1);
*/
/*
-- 3. procedura pievienotjot klientu automatiski genere lietotajvardu
Drop procedure if exists jauns_klients;
DELIMITER $$ 
Create procedure jauns_klients(vards varchar(45), uzvards varchar(45), telefons varchar(12), epasts varchar(45), pilseta varchar(45), iela varchar(45))
BEGIN
	declare idKl int;
    declare lietotajv varchar(45);
    set idKl = null;	  
    set lietotajv = concat("K", (select count(*) from klients)+1, left(vards,3),left(uzvards,3));
    -- select lietotajv;
    insert into kursa_darbs.klients values(idKl, vards, uzvards, telefons, epasts, pilseta, iela, lietotajv);
    SELECT * FROM klients WHERE idKlients=LAST_INSERT_ID();
END $$
Delimiter ;
call jauns_klients('Juris', 'Liepa', '26965588','epasts11@gmail.com', 'Jelgava', 'Pētera 4');
*/

-- ----------------------------------------------------------------------------------------------------------------------------------------------------------------

-- ----------------------------------------------------------------------------------------------------------------------------------------------------------------
-- trigeri

-- 1. dabut jana reģistŗētā klienta informāciju(vardu, uzvardu, epastu, lietotajvardu)
/*
drop trigger if exists klienta_info;
DELIMITER $$
CREATE TRIGGER klienta_info after insert on klients
FOR EACH ROW
	BEGIN
		SET @vards=NEW.Vards;
		SET @uzvards=NEW.Uzvards;
        set @epasts=NEW.Epasts;
        SET @lietv=NEW.Lietotajvards;
       
	END
$$ DELIMITER ;
*/
/*
call jauns_klients('Ieva', 'Liepa', '26965588','epasts11@gmail.com', 'Jelgava', 'Pētera 4');
select @vards as "Vārds", @uzvards as "Uzvārds", @epasts as "Epasts", @lietv as "Lietotajvārds";
*/

-- 2. parabudit samaksats, ja 1, tad ievieto iekšā tekstu"samaksats", ja 0 ievieto tekstu "nav samaskats"
/*
drop trigger if exists apmaksas_stauss;
DELIMITER $$
CREATE TRIGGER apmaksas_stauss before INSERT ON pasutijums
FOR EACH ROW
	BEGIN
		if(new.Samaksats = '0') then
			set new.Samaksats='Nav apmaksāts';
		elseif(new.Samaksats = '1') then
			set new.Samaksats='Apmaksāts';
		else 
			set new.Samaksats='Nav infromācijas';
	end if;
END
$$ DELIMITER ;
*/
/*
-- call jauns_pasutijums_ar_atlaidi(1,1,'2023-01-09', 1, '1');
-- SELECT * FROM pasutijums WHERE idPasutijums=LAST_INSERT_ID();

-- 3. Cik jauni pasutijumi ir veikti dienas laikā
/*
drop trigger if exists pasutijumu_skaits;
DELIMITER $$
CREATE TRIGGER pasutijumu_skaits after INSERT ON pasutijums
FOR EACH ROW
	BEGIN
		if(new.Pasutijuma_datums = current_date()) then
			set @tot = @tot+1;            
		end if;	
END
$$ DELIMITER ;
*/
/*
-- set @tot = 0;
call jauns_pasutijums_ar_atlaidi(1,2,current_date(), 1, '1');
select @tot as "Pasūtijumu skaits";
*/


