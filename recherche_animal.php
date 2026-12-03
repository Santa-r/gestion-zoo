<?php
session_start();
require_once("connexion.php");
?>
<link rel="stylesheet" href="style_recherche.css?v=1">


<div class="container">


<h2>Rechercher un animal</h2>

<form method="POST">

Nom animal : <input type="text" name="nom"><br><br>

Espèce : <input type="text" name="espece"><br><br>

Enclos : <input type="text" name="enclos"><br><br>

<input type="submit" value="Rechercher">

<br><br> <a href="accueil.php">Retour accueil</a><br>

<a href="gestion_animal.php">Gérer les animaux</a>

</form>

<?php

if(isset($_POST['nom']) || isset($_POST['espece']) || isset($_POST['enclos'])){

    if(empty($_POST['nom']) && empty($_POST['espece']) && empty($_POST['enclos'])){
        echo "<p style='color:red;'>Veuillez remplir au moins un champ</p>";
    }
    else{

        $sql = "SELECT a.id_rfid, a.nom_animal, e.nom_usuel, a.id_enclos  FROM animal a JOIN espece e ON a.id_espece = e.id_espece";

        $conditions = [];

        if(!empty($_POST['nom'])){
            $conditions[] = "LOWER(a.nom_animal) LIKE LOWER(:nom)";
        }

        if(!empty($_POST['espece'])){
            $conditions[] = "LOWER(e.nom_usuel) LIKE LOWER(:espece)";
        }

        if(!empty($_POST['enclos'])){
            $conditions[] = "a.id_enclos = :enclos";
        }

        $sql .= " WHERE " . implode(" AND ", $conditions);

        $stid = oci_parse($conn, $sql);

        if(!empty($_POST['nom'])){
            $nom = "%".$_POST['nom']."%";
            oci_bind_by_name($stid, ":nom", $nom);
        }

        if(!empty($_POST['espece'])){
            $espece = "%".$_POST['espece']."%";
            oci_bind_by_name($stid, ":espece", $espece);
        }

        if(!empty($_POST['enclos'])){
            oci_bind_by_name($stid, ":enclos", $_POST['enclos']);
        }

        oci_execute($stid);

        $rows = [];

        while($row = oci_fetch_array($stid, OCI_ASSOC)){
            $rows[] = $row;
        }

        if(count($rows) > 0){

            echo "<table border='1'>";
            echo "<tr>
            <th>Nom</th>
            <th>Espèce</th>
            <th>Enclos</th>
            <th>Détail</th>
            </tr>";

            foreach($rows as $row){
                echo "<tr>";
                echo "<td>".$row['NOM_ANIMAL']."</td>";
                echo "<td>".$row['NOM_USUEL']."</td>";
                echo "<td>".$row['ID_ENCLOS']."</td>";
                echo "<td>
                <a href='detail_animal.php?id=".$row['ID_RFID']."'>Voir</a>
                </td>";
                echo "</tr>";
            }

            echo "</table>";

        }else{
            echo "<p>Aucun résultat</p>";
        }

    }
}
?>
