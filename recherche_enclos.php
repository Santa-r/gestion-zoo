<?php
session_start();
require_once("connexion.php");
?>
<link rel="stylesheet" href="style_recherche.css?v=1">


<div class="container">
<h2>Rechercher un enclos</h2>

<form method="GET">

ID enclos : <input type="text" name="id"><br><br>

Surface minimale : <input type="number" name="surface"><br><br>

Particularité : <input type="text" name="particularite"><br><br>

<input type="submit" value="Rechercher">

<br><br> <a href="accueil.php">Retour accueil</a>

</form>

<?php

if(isset($_GET['id']) || isset($_GET['surface']) || isset($_GET['particularite'])){


if(empty($_GET['id']) && empty($_GET['surface']) && empty($_GET['particularite'])){
        echo "<p style='color:red;'>Veuillez remplir au moins un champ</p>";
    }
    else{

        $sql = "SELECT id_enclos, surface, particularite, id_zone FROM enclos";

        $conditions = [];

        // filtres
        if(!empty($_GET['id'])){
            $conditions[] = "UPPER(id_enclos) LIKE :id";
        }

        if(!empty($_GET['surface'])){
            $conditions[] = "surface >= :surface";
        }

        if(!empty($_GET['particularite'])){
            $conditions[] = "UPPER(particularite) LIKE :particularite";
        }

        $sql .= " WHERE " . implode(" AND ", $conditions);

        $stid = oci_parse($conn,$sql);

        if(!empty($_GET['id'])){
            $id = "%".strtoupper($_GET['id'])."%";
            oci_bind_by_name($stid, ":id", $id);
        }

        if(!empty($_GET['surface'])){
            oci_bind_by_name($stid, ":surface", $_GET['surface']);
        }

        if(!empty($_GET['particularite'])){
            $part = "%".strtoupper($_GET['particularite'])."%";
            oci_bind_by_name($stid, ":particularite", $part);
        }

        oci_execute($stid);

        $rows = [];

        while($row = oci_fetch_array($stid, OCI_ASSOC)){
            $rows[] = $row;
        }

        if(count($rows) > 0){

            echo "<table border='1'>";
            echo "<tr>
            <th>ID enclos</th>
            <th>Surface</th>
            <th>Particularité</th>
            <th>Zone</th>
            <th>Détail</th>
            </tr>";

            foreach($rows as $row){
                echo "<tr>";
                echo "<td>".$row['ID_ENCLOS']."</td>";
                echo "<td>".$row['SURFACE']."</td>";
                echo "<td>".$row['PARTICULARITE']."</td>";
                echo "<td>".$row['ID_ZONE']."</td>";
                echo "<td><a href='detail_enclos.php?id=".$row['ID_ENCLOS']."'>Voir</a></td>";
                echo "</tr>";
            }

            echo "</table>";

        }else{
            echo "<p>Aucun résultat</p>";
        }

    }
}
?>
