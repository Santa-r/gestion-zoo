<?php
session_start();
require_once("connexion.php");
?>

<link rel="stylesheet" href="style_recherche.css">

<div class="container">

<h2>Résultats de recherche</h2>

<?php

if(isset($_GET['recherche']) && !empty($_GET['recherche'])){

    $recherche = "%".strtolower($_GET['recherche'])."%";

    echo "<p><b>Recherche :</b> ".htmlspecialchars($_GET['recherche'])."</p>";
    echo "<hr>";

    echo "<h3>Animaux</h3>";

    $sql = "SELECT id_rfid, nom_animal FROM animal WHERE LOWER(nom_animal) LIKE :recherche";

    $stid = oci_parse($conn,$sql);
    oci_bind_by_name($stid, ":recherche", $recherche);
    oci_execute($stid);

    $found = false;

    while($row = oci_fetch_array($stid, OCI_ASSOC)){
        $found = true;
        echo "<p>
        <a href='detail_animal.php?id=".$row['ID_RFID']."'>
        ".$row['NOM_ANIMAL']."
        </a>
        </p>";
    }

    if(!$found){
        echo "<p>Aucun animal trouvé</p>";
    }

    echo "<hr>";

    echo "<h3>Zones</h3>";

    $sql = "SELECT id_zone, type_zone FROM zone WHERE LOWER(type_zone) LIKE :recherche";

    $stid = oci_parse($conn,$sql);
    oci_bind_by_name($stid, ":recherche", $recherche);
    oci_execute($stid);

    $found = false;

    while($row = oci_fetch_array($stid, OCI_ASSOC)){
        $found = true;
        echo "<p>
        <a href='detail_zone.php?id=".$row['ID_ZONE']."'>
        ".$row['TYPE_ZONE']."
        </a>
        </p>";
    }

    if(!$found){
        echo "<p>Aucune zone trouvée</p>";
    }

    echo "<hr>";

    echo "<h3>Enclos</h3>";

    $sql = "SELECT id_enclos FROM enclos WHERE LOWER(id_enclos) LIKE :recherche";

    $stid = oci_parse($conn,$sql);
    oci_bind_by_name($stid, ":recherche", $recherche);
    oci_execute($stid);

    $found = false;

    while($row = oci_fetch_array($stid, OCI_ASSOC)){
        $found = true;
        echo "<p>
        <a href='detail_enclos.php?id=".$row['ID_ENCLOS']."'>
        ".$row['ID_ENCLOS']."
        </a>
        </p>";
    }

    if(!$found){
        echo "<p>Aucun enclos trouvé</p>";
    }

    echo "<hr>";

    echo "<h3>Personnel</h3>";

    $sql = "SELECT id_perso, nom_perso, prenom_perso FROM personnel  WHERE LOWER(nom_perso) LIKE :recherche1 OR LOWER(prenom_perso) LIKE :recherche2";

    $stid = oci_parse($conn,$sql);
    oci_bind_by_name($stid, ":recherche1", $recherche);
    oci_bind_by_name($stid, ":recherche2", $recherche);
    oci_execute($stid);

    $found = false;

    while($row = oci_fetch_array($stid, OCI_ASSOC)){
        $found = true;
        echo "<p>
        <a href='detail_personnel.php?id=".$row['ID_PERSO']."'>
        ".$row['PRENOM_PERSO']." ".$row['NOM_PERSO']."
        </a>
        </p>";
    }

    if(!$found){
        echo "<p>Aucun personnel trouvé</p>";
    }

}else{
    echo "<p>Veuillez entrer un mot clé</p>";
}
?>

<br><br> <a href="accueil.php">Retour accueil</a>

</div>