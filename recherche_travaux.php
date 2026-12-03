<?php
session_start();
require_once("connexion.php");
?>
<link rel="stylesheet" href="style_recherche.css?v=1">


<div class="container">
    
<h2>Recherche travaux</h2>

<form method="GET">

ID travaux : <input type="text" name="id"><br><br>

Nature travaux : <input type="text" name="nature"><br><br>

<input type="submit" value="Rechercher">

<br><br> <a href="accueil.php">Retour accueil</a>

</form>

<?php

if(isset($_GET['id']) || isset($_GET['nature'])){

    if(empty($_GET['id']) && empty($_GET['nature'])){
        echo "<p style='color:red;'>Veuillez remplir au moins un champ</p>";
    }
    else{

        $sql = "SELECT id_travaux, nature_t FROM travaux";

        $conditions = [];

        if(!empty($_GET['id'])){
            $conditions[] = "UPPER(id_travaux) LIKE :id";
        }

        if(!empty($_GET['nature'])){
            $conditions[] = "REPLACE(UPPER(nature_t),' ','') LIKE REPLACE(:nature,' ','')";
        }

        $sql .= " WHERE " . implode(" AND ", $conditions);

        $stid = oci_parse($conn,$sql);

        if(!empty($_GET['id'])){
            $id = "%".strtoupper(trim($_GET['id']))."%";
            oci_bind_by_name($stid, ":id", $id);
        }

        if(!empty($_GET['nature'])){
            $nature = trim($_GET['nature']);
            $nature = preg_replace('/\s+/', ' ', $nature);
            $nature = "%".strtoupper($nature)."%";
            oci_bind_by_name($stid, ":nature", $nature);
        }

        oci_execute($stid);

        $rows = [];

        while($row = oci_fetch_array($stid, OCI_ASSOC)){
            $rows[] = $row;
        }

        if(count($rows) > 0){

            echo "<table border='1'>";
            echo "<tr>
            <th>ID</th>
            <th>Nature</th>
            <th>Détail</th>
            </tr>";

            foreach($rows as $row){
                echo "<tr>";
                echo "<td>".$row['ID_TRAVAUX']."</td>";
                echo "<td>".$row['NATURE_T']."</td>";
                echo "<td><a href='detail_travaux.php?id=".$row['ID_TRAVAUX']."'>Voir</a></td>";
                echo "</tr>";
            }

            echo "</table>";

        }else{
            echo "<p>Aucun résultat</p>";
        }

    }
}
?>
