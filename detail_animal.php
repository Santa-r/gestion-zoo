<?php
session_start();
require_once("connexion.php");


$id = $_GET['id'];

$sql = "SELECT a.nom_animal,
            a.date_naissance,
            a.poids,
            a.regime,
            a.id_enclos,
            e.nom_usuel,
            p.nom_perso,
            p.prenom_perso,
            pa.nom_parrain,
            pa.prenom_parrain,
            c.nom_presta,
            c.niveau,
            c.date_c
        FROM animal a LEFT JOIN espece e ON a.id_espece = e.id_espece
        LEFT JOIN personnel p ON a.id_perso = p.id_perso
        LEFT JOIN contribue c ON a.id_rfid = c.id_rfid
        LEFT JOIN parrain pa ON c.id_parrain = pa.id_parrain WHERE a.id_rfid = :id";

$stid = oci_parse($conn,$sql);

oci_bind_by_name($stid, ":id", $id);

oci_execute($stid);

$row = oci_fetch_array($stid, OCI_ASSOC);
?>
<link rel="stylesheet" href="style_detail.css?v=1">

<div class="container">

<h2>Détail animal</h2>

<p><b>Nom :</b> <?php echo $row['NOM_ANIMAL']; ?></p>

<p><b>Espèce :</b> <?php echo $row['NOM_USUEL']; ?></p>

<p><b>Date naissance :</b> <?php echo $row['DATE_NAISSANCE']; ?></p>

<p><b>Poids :</b> <?php echo $row['POIDS']; ?></p>

<p><b>Régime :</b> <?php echo $row['REGIME']; ?></p>

<p><b>Enclos :</b> <?php echo $row['ID_ENCLOS']; ?></p>

<p><b>Soigneur attitré :</b>
<?php echo $row['PRENOM_PERSO']." ".$row['NOM_PERSO']; ?>
</p>

<hr>

<h3>Parrainage</h3>

<p><b>Parrain :</b>
<?php
if($row['NOM_PARRAIN']){
echo $row['PRENOM_PARRAIN']." ".$row['NOM_PARRAIN'];
}else{
echo "Aucun parrain";
}
?>
</p>

<p><b>Niveau contribution :</b>
<?php
if($row['NIVEAU']){
echo $row['NIVEAU'];
}else{
echo "Aucune contribution";
}
?>
</p>

<p><b>Prestation :</b>
<?php
if($row['NOM_PRESTA']){
echo $row['NOM_PRESTA'];
}else{
echo "Aucune préstation";
}
?>
</p>

<p><b>Date contribution :</b>
<?php
if($row['DATE_C']){
echo $row['DATE_C'];
}else{
echo "Aucune date";
}
?>
</p>
<br><br>
<a href="recherche_animal.php">Retour recherche animaux</a><br>
<a href="accueil.php">Retour accueil</a>