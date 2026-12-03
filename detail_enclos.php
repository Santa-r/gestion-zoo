<?php
session_start();
require_once("connexion.php");

if(!isset($_GET['id'])){
    echo "ID manquant";
    exit;
}

$id = $_GET['id'];

$sql = "SELECT e.id_enclos,
               e.surface,
               e.particularite,
               z.type_zone
        FROM enclos e LEFT JOIN zone z ON e.id_zone = z.id_zone WHERE e.id_enclos = :id";

$stid = oci_parse($conn,$sql);
oci_bind_by_name($stid, ":id", $id);
oci_execute($stid);

$enclos = oci_fetch_array($stid, OCI_ASSOC);
?>
<link rel="stylesheet" href="style_detail.css?v=1">

<div class="container">

<h2>Détail enclos</h2>

<p><b>ID :</b> <?php echo $enclos['ID_ENCLOS']; ?></p>

<p><b>Surface :</b> <?php echo $enclos['SURFACE']; ?></p>

<p><b>Particularité :</b>
<?php
if($enclos['PARTICULARITE']){
    echo $enclos['PARTICULARITE'];
}else{
    echo "Aucune";
}
?>
</p>

<p><b>Zone :</b> <?php echo $enclos['TYPE_ZONE']; ?></p>

<hr>

<h3>Animaux dans cet enclos</h3>

<?php

$sql = "SELECT nom_animal FROM animal WHERE id_enclos = :id";

$stid = oci_parse($conn,$sql);
oci_bind_by_name($stid, ":id", $id);
oci_execute($stid);

$animaux = [];

while($row = oci_fetch_array($stid, OCI_ASSOC)){
    $animaux[] = $row['NOM_ANIMAL'];
}

if(count($animaux) > 0){
    echo "<p><b>Animaux :</b> ".implode(", ", $animaux)."</p>";
}else{
    echo "<p>Aucun animal dans cet enclos</p>";
}
?>

<br><br> <a href="recherche_enclos.php">Retour recherche enclos</a><br> 
<a href="accueil.php">Retour accueil</a>
