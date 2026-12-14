<?php
require_once("config.php");
echo '
	<meta charset="UTF-8">
	<link rel="stylesheet" href="instrumenti_stils.css">
	<a href="instrumenti.html" class = "backtextcolor">Atpakaļ</a>
';
echo '	
	<h2 class="textheading">Tabulu saraksts</h2>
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
		echo' </div>
		<br>
		<nav>
			<ul>
				<li><a href="tabulas_izvele_pievienosanai.php">Pievienot ierakstu</a></li>
				<li><a href="tabulas_izvele_dzesanai.php">Dzēst ierakstu</a></li>
			</ul>
		</nav>
	</main>
';
		
?>