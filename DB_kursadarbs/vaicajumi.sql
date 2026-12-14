#pasutijuma summas aprekinasana
/*
UPDATE 
	instrumenti, pasutijums
SET
	Summa = Cena - (Atlaide*Cena)/100
WHERE
	instrumenti.idinstrumenti=pasutijums.idinstrumenti
*/

#1.Kas nopirka instrumentu, kura modeļa nosaukumā ir burts M (vards, uzvards, modelis)
/*
select vards, uzvards, modelis 
from klients, pasutijums, instrumenti 
where klients.idKlients=pasutijums.idKlients and instrumenti.idinstrumenti=pasutijums.idInstrumenti and modelis like "%M%"
*/

#2.Visdārgāko mūzikas instrumentu (instr_veids, modelis, cena)
/*
select I_nosaukums, modelis, cena
from instrumenta_veids, instrumenti
where instrumenta_veids.idInstrumenta_veids=instrumenti.idInstrumenta_veids
and cena=(select max(cena) from instrumenti)
*/

#3.Ko katrs pircējs ir pasūtījis (id,vards, uzvards, instr_veids) (sakartot ausgosa seciba pec id)
/*
select  klients.idKlients, vards, uzvards, I_nosaukums, modelis
from klients, pasutijums, instrumenti, instrumenta_veids
where klients.idKlients=pasutijums.idKlients and pasutijums.idInstrumenti=instrumenti.idinstrumenti and instrumenti.idInstrumenta_veids=instrumenta_veids.idInstrumenta_veids
order by klients.idKlients
*/

#4.Vispirktāko mūzikas instrumentu (instr_veids, modelis, daudzums)
/*
select I_nosaukums, modelis, Count(pasutijums.idinstrumenti) as Daudzums
from instrumenta_veids, instrumenti, pasutijums
where instrumenta_veids.idInstrumenta_veids=instrumenti.idInstrumenta_veids and pasutijums.idInstrumenti=instrumenti.idinstrumenti
Group by pasutijums.idInstrumenti
Order by Daudzums DESC
limit 1
*/

#5.izvadit klientus, alfabeta seciba pec uzvārda, pasutijuma datums diltošā seciba (id, vards, uzvards, pasutijuma datums)
/*
select vards, uzvards, pasutijuma_datums
from klients, pasutijums
where  klients.idKlients=pasutijums.idKlients
order by uzvards, Pasutijuma_datums desc
*/

#6. izvadit klienta ar id=2 veiktos pasūtījumus(vards, uzvards, kategorijas nos, instr_veida nos, instr modelis, cena, firma, pasutijuma nr,datums, atlaide, summa, maksajuma_veids )
/*
select vards, uzvards, K_nosaukums, I_nosaukums, modelis, cena, F_nosaukums, pasutijuma_nummurs, pasutijuma_datums, atlaide, summa, veids
from klients, pasutijums, maksajuma_veids, instrumenti, firma, instrumenta_veids, kategorija
where klients.idKlients=pasutijums.idKlients 
and pasutijums.idInstrumenti=instrumenti.idinstrumenti
and maksajuma_veids.idMaksajuma_veids=pasutijums.idMaksajuma_veids
and firma.idFirma=instrumenti.idFirma
and kategorija.idkategorija=instrumenta_veids.idKategorija
and instrumenta_veids.idInstrumenta_veids=instrumenti.idInstrumenta_veids
and klients.idKlients = 2
*/

#7.visi klienti, kas nav veikuši samaksu vai veic maksājumu ar maksākjumu karti (id, vards, uzvards, samaksa, maksajuma veids)
/*
select klients.idKlients, vards, uzvards, veids, samaksats
from klients, pasutijums, maksajuma_veids
where klients.idKlients=pasutijums.idKlients and maksajuma_veids.idMaksajuma_veids=pasutijums.idMaksajuma_veids
and (Samaksats = 0 or veids = "Maksājumu karte")
*/

#8.Aprēķināt kopējos ieņēmumus 2022.gada 17.oktobrī
/*
select pasutijuma_datums, sum(summa) as "kopejie ienemumi"
from pasutijums
where Pasutijuma_datums = "2022-10-17"
*/

#9.Aprēķināt klienta ar id=4 kopējo cenu par visiem veiktajiem pasūtījumiem un veikto pasutijumu skaitu(id, vards, uzvards, kopsumma, pasutijumu skaits)
/*
select klients.idKlients, vards, uzvards, sum(summa) as "kopsumma", count(pasutijums.idPasutijums) as "pasūtijumu skaits"
from klients, pasutijums
where  klients.idKlients=pasutijums.idKlients
and klients.idKlients = 4
*/

#10.Aprēķināt ieņēmumus pārdodot visa veida instrumentus kategorijā ģitāra un cik instrumenti ir pārdoti šajā kategorijā (karegorijas nosaukums, pardoto instrumentu skaits, kopsumma)
/*
select K_nosaukums, count(pasutijums.idPasutijums) as "pardoto instrumentu skaits", sum(summa) as "kopsumma"
from kategorija, instrumenta_veids, instrumenti, pasutijums
where kategorija.idkategorija=instrumenta_veids.idKategorija
and instrumenta_veids.idInstrumenta_veids=instrumenti.idInstrumenta_veids
and pasutijums.idInstrumenti=instrumenti.idinstrumenti
and (pasutijums.idInstrumenti between 1 and 5)
*/
