<?php
session_start();
require_once("connexion.php");
?>
<link rel="stylesheet" href="style_recherche.css">


<div class="container">

<h2>Rechercher la compatibilité d'une espèce</h2>

<form method="GET">

Espèce : <input type="text" name="espece">

<input type="submit" value="Vérifier">

</form>

<?php

if(isset($_GET['espece'])){

    if(empty($_GET['espece'])){
        echo "<p style='color:red;'>Veuillez remplir le champ</p>";
    }
    else{

        $espece = "%".strtoupper($_GET['espece'])."%";

        $sql = "SELECT id_espece, nom_usuel FROM espece WHERE UPPER(nom_usuel) LIKE :espece";

        $stid = oci_parse($conn,$sql);
        oci_bind_by_name($stid, ":espece", $espece);
        oci_execute($stid);

        $found = false;

        while($row = oci_fetch_array($stid, OCI_ASSOC)){

            $found = true;

            $id = $row['ID_ESPECE'];

            echo "<h3>".$row['NOM_USUEL']."</h3>";

            $sql2 = "SELECT e.nom_usuel FROM supporte s JOIN espece e ON s.id_esp2 = e.id_espece WHERE s.id_esp1 = :id";

            $stid2 = oci_parse($conn,$sql2);
            oci_bind_by_name($stid2, ":id", $id);
            oci_execute($stid2);

            $compatibles = [];

            while($r = oci_fetch_array($stid2, OCI_ASSOC)){
                $compatibles[] = $r['NOM_USUEL'];
            }

            if(count($compatibles) == 0){
                echo "<p>Cette espèce ne supporte aucune autre.</p>";
            }else{

                echo "<table border='1'>";
                echo "<tr><th>Espèces compatibles</th></tr>";

                foreach($compatibles as $c){
                    echo "<tr>";
                    echo "<td>".$c."</td>";
                    echo "</tr>";
                }

                echo "</table>";
            }

            echo "<br>";
        }

        if(!$found){
            echo "<p>Espèce introuvable.</p>";
        }

    }
}
?>

<br>
<a href="accueil.php">Retour accueil</a>
