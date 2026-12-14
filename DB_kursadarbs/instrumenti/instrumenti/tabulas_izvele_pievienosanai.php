<?php
require_once("config.php");
echo '
<meta charset="UTF-8">
<link rel="stylesheet" href="instrumenti_stils.css">';
echo '
<a href="tabulu_saraksts.php" class = "backtextcolor">Atpakaļ</a>
<h2 class="textheading">Tabulas izvēle jauna ieraksta pievienošanai</h2>
<main class="container">
	<br>';
		echo'<div class="tsarakts">';
		$vaicajums="show tables";
		$rezultats=$conn->query($vaicajums);  //objekts
		$i=1;
		while($rinda=$rezultats->fetch_assoc()){ //masivs
		//print_r($rinda);
		echo $i.". ".$rinda ["Tables_in_kursa_darbs"];
		echo "<br>";
		$i++;
		}
	echo'</div>';
	echo "<br>";
	//forma
	echo '
	<form action="ieraksta_izveide_pievienosanai.php"method="post"> 

	<label for="table" class="atkape"><b>Ievadiet tabulas nosaukumu</b></label>
	<input type="text" name="table" required>

	<input type="submit" value="Tabulas saturs">

	</form>
	<br>';
echo '</main>';	
?>