<?php
require_once("config.php");
echo '
	<meta charset="UTF-8">
	<link rel="stylesheet" href="instrumenti_stils.css">';
echo '
<a href="tabulas_izvele_dzesanai.php" class = "backtextcolor">Atpakaļ</a>';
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


	echo "<h3 class='atkape'>Piemēri datu dzēšanai</h3>";
	echo'
	<b class="atkape">Piemērs ieraksta dzēšanai tabulai "Firma":</b>
	<pre class="atkape">delete from  firma where idFirma=27
	</pre>
	<b class="atkape">Piemērs ieraksta dzēšanai tabulai "Instrumenta veids":</b>
	<pre class="atkape">delete from instrumenta_veids where idInstrumenta_veids=16
	</pre>
	<b class="atkape">Piemērs ieraksta dzēšanai tabulai "Instrumenti":</b>
	<pre class="atkape">delete from instrumenti where idinstrumenti=30
	</pre>
	<b class="atkape">Piemērs ieraksta dzēšanai tabulai "Kategorija":</b>
	<pre class="atkape">delete from  kategorija where idkategorija=5
	</pre>
	<b class="atkape">Piemērs ieraksta dzēšanai tabulai "Klients":</b>
	<pre class="atkape">delete from  klients where idKlients=10
	</pre>
	<b class="atkape">Piemērs ieraksta dzēšanai tabulai "Maksājuma veids":</b>
	<pre class="atkape">delete from  maksajuma_veids where idMaksajuma_veids=4
	</pre>
	<b class="atkape">Piemērs ieraksta dzēšanai tabulai "Pasūtījums":</b>
	<pre class="atkape">delete from  pasutijums where idPasutijums=15
	</pre>

	';
	//forma

	echo '
	<form action="dzesanas_rezultats.php"method="post" class="atkape"> 
	<label for="ieraksts"><b>Kuru ierakstu dzēst:</b></label>
	<br>
	<textarea name="ieraksts" required rows="4" cols="80"></textarea>
	<br><br>
	<input type="submit" value="Ieraksta dzēšana">
	<input type="hidden" name="tabula" value='.$tabula.'>
	</form>
	<br>
	';
echo '</main>
<br>';	

?>