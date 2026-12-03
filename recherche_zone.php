<?php
session_start();
require_once("connexion.php");
?>
<link rel="stylesheet" href="style_recherche.css?v=1">


<div class="container">

<h2>Rechercher une zone</h2>

<form method="GET">

ID zone : <input type="text" name="id"><br><br>

Type de zone : <input type="text" name="zone"><br><br>

<input type="submit" value="Rechercher"><br><br>

<a href="accueil.php">Retour accueil</a>

</form>

<?php

if(isset($_GET['id']) || isset($_GET['zone'])){

    if(empty($_GET['id']) && empty($_GET['zone'])){
        echo "<p style='color:red;'>Veuillez remplir au moins un champ</p>";
    }
    else{

        $sql = "SELECT id_zone, type_zone FROM zone";

        $conditions = [];

        // filtres
        if(!empty($_GET['id'])){
            $conditions[] = "UPPER(id_zone) LIKE :id";
        }

        if(!empty($_GET['zone'])){
            $conditions[] = "UPPER(type_zone) LIKE :zone";
        }

        $sql .= " WHERE " . implode(" AND ", $conditions);

        $stid = oci_parse($conn,$sql);

        if(!empty($_GET['id'])){
            $id = "%".strtoupper($_GET['id'])."%";
            oci_bind_by_name($stid, ":id", $id);
        }

        if(!empty($_GET['zone'])){
            $zone = "%".strtoupper($_GET['zone'])."%";
            oci_bind_by_name($stid, ":zone", $zone);
        }

        oci_execute($stid);

        $rows = [];

        while($row = oci_fetch_array($stid, OCI_ASSOC)){
            $rows[] = $row;
        }

        if(count($rows) > 0){

            echo "<table border='1'>";
            echo "<tr><th>ID Zone</th><th>Type</th><th>Détail</th></tr>";

            foreach($rows as $row){
                echo "<tr>";
                echo "<td>".$row['ID_ZONE']."</td>";
                echo "<td>".$row['TYPE_ZONE']."</td>";
                echo "<td><a href='detail_zone.php?id=".$row['ID_ZONE']."'>Voir</a></td>";
                echo "</tr>";
            }

            echo "</table>";

        }else{
            echo "<p>Aucun résultat</p>";
        }

    }
}
?>
