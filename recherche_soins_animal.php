<?php
session_start();
require_once("connexion.php");
?>
<link rel="stylesheet" href="style_recherche.css?v=1">


<div class="container">

<h2>Rechercher un soin effectué sur un animal</h2>

<form method="POST">

<div class="field">
    <label>Nom animal :</label>
    <input type="text" name="animal">
</div>

<div class="field">
    <label>Type de soin :</label>
    <input type="text" name="soin">
</div>

<input type="submit" value="Rechercher">

<br><br>
<a href="accueil.php">Retour accueil</a>

</form>

</div>
<?php

if(isset($_POST['animal']) || isset($_POST['soin'])){

    if(empty($_POST['animal']) && empty($_POST['soin'])){
        echo "<p style='color:red;'>Veuillez remplir au moins un champ</p>";
    }
    else{

        $sql = "SELECT a.id_rfid,
                       a.nom_animal,
                       p.nom_perso,
                       p.prenom_perso,
                       s.id_soin,
                       s.type_soin,
                       pr.date_s
                FROM prodigue pr JOIN personnel p ON pr.id_perso = p.id_perso
                JOIN soin s ON pr.id_soin = s.id_soin
                JOIN animal a ON pr.id_rfid = a.id_rfid";

        $conditions = [];

        if(!empty($_POST['animal'])){
            $conditions[] = "LOWER(a.nom_animal) LIKE LOWER(:animal)";
        }

        if(!empty($_POST['soin'])){
            $conditions[] = "LOWER(s.type_soin) LIKE LOWER(:soin)";
        }

        $sql .= " WHERE " . implode(" AND ", $conditions);

        $stid = oci_parse($conn,$sql);

        if(!empty($_POST['animal'])){
            $animal = "%".$_POST['animal']."%";
            oci_bind_by_name($stid, ":animal", $animal);
        }

        if(!empty($_POST['soin'])){
            $soin = "%".$_POST['soin']."%";
            oci_bind_by_name($stid, ":soin", $soin);
        }

        oci_execute($stid);

        $rows = [];

        while($row = oci_fetch_array($stid, OCI_ASSOC)){
            $rows[] = $row;
        }

        if(count($rows) > 0){

            echo "<table border='1'>";
            echo "<tr>
            <th>Animal</th>
            <th>Soigneur</th>
            <th>Soin</th>
            <th>Date</th>
            <th>Détail animal</th>
            </tr>";

            foreach($rows as $row){
                echo "<tr>";
                echo "<td>".$row['NOM_ANIMAL']."</td>";
                echo "<td>".$row['NOM_PERSO']." ".$row['PRENOM_PERSO']."</td>";
                echo "<td>".$row['TYPE_SOIN']."</td>";
                echo "<td>".$row['DATE_S']."</td>";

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
