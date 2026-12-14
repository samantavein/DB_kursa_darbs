<?php
echo "<meta charset='utf-8'>";
$dblocation='localhost';
$dbuser='root';
$dbpasswd="";
$dbname="kursa_darbs";
$conn = new mysqli($dblocation, $dbuser, $dbpasswd);
if ($conn->connect_error) {
	echo "Nevar savienoties ar DB: ".$conn->connect_error;
	}
$conn->set_charset("utf8"); //uzliek utf 8

$vaicajums="use kursa_darbs"; //piesledzas DB
$resultats=$conn->query($vaicajums);

?>