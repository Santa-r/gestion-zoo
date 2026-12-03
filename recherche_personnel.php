<?php
session_start();
require_once("connexion.php");
?>
<link rel="stylesheet" href="style_recherche.css">

<div class="container">

<h2>Rechercher un personnel</h2>


<form method="GET">

Nom : <input type="text" name="nom"><br><br>
Prénom : <input type="text" name="prenom"><br><br>

Type d'emploi : <input type="text" name="type"><br><br>

<input type="submit" value="Rechercher">

<br><br> <a href="accueil.php">Retour accueil</a>

</form>

<?php

if(isset($_GET['nom']) || isset($_GET['prenom']) || isset($_GET['type'])){

    if(empty($_GET['nom']) && empty($_GET['prenom']) && empty($_GET['type'])){
        echo "<p style='color:red;'>Veuillez remplir au moins un champ</p>";
    }
    else{

        $sql = "SELECT id_perso, nom_perso, prenom_perso, type_emploi FROM personnel";

        $conditions = [];

        // filtres
        if(!empty($_GET['nom'])){
            $conditions[] = "LOWER(nom_perso) LIKE LOWER(:nom)";
        }

        if(!empty($_GET['prenom'])){
            $conditions[] = "LOWER(prenom_perso) LIKE LOWER(:prenom)";
        }

        if(!empty($_GET['type'])){
            $conditions[] = "LOWER(type_emploi) LIKE LOWER(:type)";
        }

        $sql .= " WHERE " . implode(" AND ", $conditions);

        $stid = oci_parse($conn,$sql);

        // bind
        if(!empty($_GET['nom'])){
            $nom = "%".$_GET['nom']."%";
            oci_bind_by_name($stid, ":nom", $nom);
        }

        if(!empty($_GET['prenom'])){
            $prenom = "%".$_GET['prenom']."%";
            oci_bind_by_name($stid, ":prenom", $prenom);
        }

        if(!empty($_GET['type'])){
            $type = "%".$_GET['type']."%";
            oci_bind_by_name($stid, ":type", $type);
        }

        oci_execute($stid);

        $rows = [];

        while($row = oci_fetch_array($stid, OCI_ASSOC)){
            $rows[] = $row;
        }

        if(count($rows) > 0){

            echo "<table border='1'>";
            echo "<tr><th>Nom</th><th>Prénom</th><th>Type</th><th>Détail</th></tr>";

            foreach($rows as $row){
                echo "<tr>";
                echo "<td>".$row['NOM_PERSO']."</td>";
                echo "<td>".$row['PRENOM_PERSO']."</td>";
                echo "<td>".$row['TYPE_EMPLOI']."</td>";
                echo "<td><a href='detail_personnel.php?id=".$row['ID_PERSO']."'>Voir</a></td>";
                echo "</tr>";
            }

            echo "</table>";

        }else{
            echo "<p>Aucun résultat</p>";
        }

    }
}
?>
