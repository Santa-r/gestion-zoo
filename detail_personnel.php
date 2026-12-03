<?php
session_start();
require_once("connexion.php");

if(!isset($_GET['id'])){
    echo "ID manquant";
    exit;
}

$id = trim($_GET['id']);

$sql = "SELECT p.nom_perso,
               p.prenom_perso,
               p.type_emploi,
               p.id_zone,
               c.salaire,
               m.nom_perso AS manager,
               r.nom_perso AS remplacant
        FROM personnel p LEFT JOIN contrat c ON p.id_perso = c.id_perso
        LEFT JOIN personnel m ON p.manage = m.id_perso
        LEFT JOIN personnel r ON p.remplace = r.id_perso WHERE p.id_perso = :id";

$stid = oci_parse($conn,$sql);
oci_bind_by_name($stid, ":id", $id);
oci_execute($stid);

$row = oci_fetch_array($stid, OCI_ASSOC);
?>

<link rel="stylesheet" href="style_detail.css?v=1">

<div class="container">
<h2>Détail personnel</h2>

<p><b>Nom :</b> <?php echo $row['NOM_PERSO']; ?></p>

<p><b>Prénom :</b> <?php echo $row['PRENOM_PERSO']; ?></p>

<p><b>Type emploi :</b> <?php echo $row['TYPE_EMPLOI']; ?></p>

<p><b>Zone :</b>
<?php
if(isset($row['ID_ZONE']) && $row['ID_ZONE']){
    echo $row['ID_ZONE'];
}else{
    echo "Non renseignée";
}
?>
</p>

<p><b>Salaire :</b>
<?php
if(isset($row['SALAIRE']) && $row['SALAIRE']){
    echo $row['SALAIRE'];
}else{
    echo "Non renseigné";
}
?>
</p>

<p><b>Manager :</b>
<?php
if(isset($row['MANAGER']) && $row['MANAGER']){
    echo $row['MANAGER'];
}else{
    echo "Aucun";
}
?>
</p>

<p><b>Remplaçant :</b>
<?php
if(isset($row['REMPLACANT']) && $row['REMPLACANT']){
    echo $row['REMPLACANT'];
}else{
    echo "Aucun";
}
?>
</p>

<br><br> <a href="recherche_personnel.php">Retour recherche personnel</a><br> <a href="accueil.php">Retour accueil</a>
