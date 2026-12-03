<?php
session_start();
require_once("connexion.php");

if(!isset($_GET['id'])){
    echo "ID manquant";
    exit;
}

$id = trim($_GET['id']);

$sql = "SELECT type_zone FROM zone WHERE id_zone = :id";
$stid = oci_parse($conn,$sql);
oci_bind_by_name($stid, ":id", $id);
oci_execute($stid);

$zone = oci_fetch_array($stid, OCI_ASSOC);
?>

<link rel="stylesheet" href="style_detail.css?v=1">

<div class="container">

<h2>Détail zone</h2>

<p><b>Zone :</b> <?php echo $zone['TYPE_ZONE']; ?></p>

<hr>

<h3>Enclos de la zone</h3>

<?php
$sql = "SELECT id_enclos, surface, particularite FROM enclos WHERE id_zone = :id";

$stid = oci_parse($conn,$sql);
oci_bind_by_name($stid, ":id", $id);
oci_execute($stid);

$found = false;

while($row = oci_fetch_array($stid, OCI_ASSOC)){
    $found = true;
?>

<p><b>Enclos :</b> <?php echo $row['ID_ENCLOS']; ?></p>
<p><b>Surface :</b> <?php echo $row['SURFACE']; ?></p>
<p><b>Particularité :</b> <?php echo $row['PARTICULARITE']; ?></p>

<hr>

<?php
}

if(!$found){
    echo "<p>Aucun enclos</p>";
}
?>

<h3>Employés de la zone</h3>

<?php
$sql = "SELECT nom_perso, prenom_perso, type_emploi FROM personnel WHERE id_zone = :id";

$stid = oci_parse($conn,$sql);
oci_bind_by_name($stid, ":id", $id);
oci_execute($stid);

$found = false;

while($row = oci_fetch_array($stid, OCI_ASSOC)){
    $found = true;
?>

<p><b>Nom :</b> <?php echo $row['NOM_PERSO']; ?></p>
<p><b>Prénom :</b> <?php echo $row['PRENOM_PERSO']; ?></p>
<p><b>Type :</b> <?php echo $row['TYPE_EMPLOI']; ?></p>

<hr>

<?php
}

if(!$found){
    echo "<p>Aucun employé</p>";
}
?>

<h3>Boutiques de la zone</h3>

<?php
$sql = "SELECT nom_boutique, type_boutique FROM boutique WHERE id_zone = :id";

$stid = oci_parse($conn,$sql);
oci_bind_by_name($stid, ":id", $id);
oci_execute($stid);

$found = false;

while($row = oci_fetch_array($stid, OCI_ASSOC)){
    $found = true;
?>

<p><b>Boutique :</b> <?php echo $row['NOM_BOUTIQUE']; ?></p>
<p><b>Type :</b> <?php echo $row['TYPE_BOUTIQUE']; ?></p>

<hr>

<?php
}

if(!$found){
    echo "<p>Aucune boutique</p>";
}
?>

<br><br> <a href="recherche_zone.php">Retour recherche zones</a><br> <a href="accueil.php">Retour accueil</a>

</div>
