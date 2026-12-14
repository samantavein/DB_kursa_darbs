<?php
require_once("config.php");
echo '<link rel="stylesheet" href="instrumenti_stils.css">';
echo '
<a href="tabulas_izvele_pievienosanai.php" class = "backtextcolor">Atpakaļ</a>';
$tabula=$_POST["tabula"];
echo"<h2 class='textheading'>Tabulas \"".$tabula."\" saturs</h2>"; //izvada tabulas nosaukumu
echo' <main class="container">
<br>';
	//sanem tabulas nosaukumu
	$vaicajums=$_POST["ieraksts"];

	//izpildit vaicajumu
	$rezultats=$conn->query($vaicajums); //objekts	

	//vaicajums
	$vaicajums2="select * from ".$tabula;
	$rezultats=$conn->query($vaicajums2); //objekts

	$tnosaukumi = $rezultats->fetch_fields();
	echo "<table class='divtabula'>";

	echo '<tr >';
		foreach ($tnosaukumi as $elements) {
			echo '<th>';
			echo $elements->name;
			echo '</th>';
		}
	echo '</tr>';

	while ($row = $rezultats->fetch_assoc())
	{echo '<tr > ';
		foreach ($row as $item) {
			echo '<td>';
			echo $item;
			echo '</td>';
		}
	echo '</tr>';
	}
	echo "</table>
	<br>";
echo '</main>
<br>';	
?>