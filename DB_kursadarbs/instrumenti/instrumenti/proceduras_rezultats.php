<?php
require_once("config.php");
echo '<link rel="stylesheet" href="instrumenti_stils.css">';
echo '
<a href="proceduru_saraksts.html" class = "backtextcolor">Atpakaļ</a>';
$procedura=$_POST["ieraksts"];
echo '<h2 class="textheading">Procedūras rezultāts</h2>';

echo'<main class="container">';
	echo'
	<br>
	<h3 class="atkape"><b>Procedūra:</b></h3>
	<pre class="atkape">'.$procedura."</pre>
	<h3 class='tcenter'><b>Izpildes rezultāts:</b></h3>";
	
	$rezultats=$conn->query($procedura); //objekts

	//tabulas datu izvads
	$lauku_nosaukumi = $rezultats->fetch_fields();
		echo "<table class='divtabula'>";

		//1.tbulas rinda, kura sarakstiti lauku nosakumi
		echo '<tr >'; //tabulas 1.rinda
			foreach ($lauku_nosaukumi as $elements) {
				echo '<th>';
				echo $elements->name;
				echo '</th>';
			}
		echo '</tr>';
		//tabulas dati

		while($row = $rezultats->fetch_assoc())
		{echo '<tr>';
			foreach($row as $item){
				echo '<td>';
				echo $item;
				echo '</td>';
			}
		echo '</tr>';
		}
		echo "</table>
		<br>
</main>";


?>