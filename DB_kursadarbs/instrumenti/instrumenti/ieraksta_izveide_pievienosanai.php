<?php
require_once("config.php");
echo '
	<meta charset="UTF-8">
	<link rel="stylesheet" href="instrumenti_stils.css">';
echo '
<a href="tabulas_izvele_pievienosanai.php" class = "backtextcolor">Atpakaļ</a>';
$tabula=$_POST["table"];
echo"<h2 class='textheading'>Tabulas \"".$tabula."\" saturs</h2>";
echo'<main class="container">
	<br>';

	//vaicajums
	$vaicajums="select * from ".$tabula;
	$rezultats=$conn->query($vaicajums); //objekts

	$tnosaukumi = $rezultats->fetch_fields();
	echo "<table class='divtabula'>";

	echo '<tr>';
		foreach ($tnosaukumi as $elements) {
			echo '<th>';
			echo $elements->name;
			echo '</th>';
		}
	echo '</tr>';

	while ($row = $rezultats->fetch_assoc())
	{echo '<tr>';
		foreach ($row as $item) {
			echo '<td>';
			echo $item;
			echo '</td>';
		}
	echo '</tr>';
	}
	echo "</table>";

	echo "<h3 class='atkape'>Piemēri datu ievietošanai</h3>";
	echo'
	<b class="atkape">Ievietošana tabulā "Firma": </b>
	<pre class="atkape">INSERT INTO firma VALUES (NULL, "Fender")
	</pre>

	<b class="atkape">Ievietošana tabulā "Instrumenta veids": </b>
	<pre class="atkape">INSERT INTO instrumenta_veids VALUES (NULL, "Kokle", 5)
	</pre>

	<b class="atkape">Ievietošana tabulā "Instrumenti": </b>
	<pre class="atkape">INSERT INTO instrumenti VALUES(NULL,1,1,"GSD-6034-BK","3/4",79.0,"Melna","Kļava")
	</pre>
	
	<b class="atkape">Ievietošana tabulā "Kategorija": </b>
	<pre class="atkape">INSERT INTO kategorija VALUES(NULL,"Piederumi")
	</pre>

	<b class="atkape">Ievietošana tabulā "Klients": </b>
	<pre class="atkape">INSERT INTO klients VALUES(NULL,"Ilze","Krūmiņa",26784525,"epasts11@gmail.com","Kuldīga","Lapu 13", " ")
	</pre>

	<b class="atkape">Ievietošana tabulā "Maksājuma veids":</b>
	<pre class="atkape">INSERT INTO maksajuma_veids VALUES(NULL,"Maksājumu karte piegādes brīdī")
	</pre>

	<b class="atkape">Ievietošana tabulā "Pasūtījums" (aprēķinot cenu):</b>
	<pre class="atkape">INSERT INTO pasutijums VALUES(NULL,1,2,"2023-01-05",0,
(select cena from instrumenti where idinstrumenti=2)-(atlaide*(select cena from instrumenti where idinstrumenti=2))/100, 1 ,"1")
	</pre>
	
	<b class="atkape">Ievietošana tabulā "Pasūtījums" (neaprēķinot cenu):</b>
	<pre class="atkape">INSERT INTO pasutijums VALUES(NULL,1,2,"2023-01-05",0, 0, 1 ,"1")</pre>
	</pre>

	';

	//forma

	echo '
	<form action="pievienosanas_rezultats.php"method="post" class="atkape"> 
	<label for="ieraksts"><b>Izveidojiet jaunu ierakstu:</b></label>
	<br>
	<textarea name="ieraksts" required rows="5" cols="160"></textarea>
	<br><br>
	<input type="submit" value="Ieraksta pievienošana">
	<input type="hidden" name="tabula" value='.$tabula.'>
	</form>
	<br>
	';

echo '</main>
<br>
';	
?>