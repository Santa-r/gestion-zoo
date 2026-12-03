<?php
session_start();
require_once("connexion.php");

if(!isset($_GET['id'])){
    echo "ID manquant";
    exit;
}

$id = trim($_GET['id']);

$sql = "SELECT t.nature_t,
               e.id_enclos,
               e.date_travaux,
               p.nom_perso,
               pr.nom_entrep
        FROM travaux LEFT JOIN effectue e ON t.id_travaux = e.id_travaux
        LEFT JOIN accomplit a ON t.id_travaux = a.id_travaux
        LEFT JOIN personnel p ON a.id_perso = p.id_perso
        LEFT JOIN realise r ON t.id_travaux = r.id_travaux
        LEFT JOIN prestataire pr ON r.id_pr = pr.id_pr WHERE t.id_travaux = :id";

$stid = oci_parse($conn,$sql);
oci_bind_by_name($stid, ":id", $id);
oci_execute($stid);

$rows = [];

while($row = oci_fetch_array($stid, OCI_ASSOC)){
    $rows[] = $row;
}
?>

<link rel="stylesheet" href="style_detail.css?v=1">

<div class="container">

<h2>Détail travaux</h2>

<?php

if(count($rows) == 0){
    echo "<p>Aucun résultat</p>";
}
else{

    echo "<p><b>Nature travaux :</b> ".$rows[0]['NATURE_T']."</p>";
    echo "<hr>";

    foreach($rows as $row){

        echo "<p><b>Enclos :</b> ".($row['ID_ENCLOS'] ? $row['ID_ENCLOS'] : "Non précisé")."</p>";

        echo "<p><b>Date travaux :</b> ".($row['DATE_TRAVAUX'] ? $row['DATE_TRAVAUX'] : "Non précisée")."</p>";

        if($row['NOM_PERSO']){
            echo "<p><b>Personnel technique :</b> ".$row['NOM_PERSO']."</p>";
        }
        elseif($row['NOM_ENTREP']){
            echo "<p><b>Prestataire :</b> ".$row['NOM_ENTREP']."</p>";
        }
        else{
            echo "<p><b>Intervenant :</b> Non renseigné</p>";
        }

        echo "<hr>";
    }
}
?>

<br><br> <a href="recherche_travaux.php">Retour recherche travaux</a><br> <a href="accueil.php">Retour accueil</a>

</div>
