<?php
session_start();
require_once("connexion.php");
?>
<link rel="stylesheet" href="style_recherche.css?v=1">


<div class="container">
<h2>Chiffre d'affaires annuel</h2>

<form method="POST">

Année : <select name="annee"> <option value="">Choisir une année</option> <option value="2024">2024</option> <option value="2025">2025</option> <option value="2026">2026</option> </select>

<input type="submit" value="Rechercher">

<br><br> <a href="accueil.php">Retour accueil</a>

</form>

<?php

if(isset($_POST['annee'])){

    if(empty($_POST['annee'])){
        echo "<p style='color:red;'>Veuillez choisir une année</p>";
    }
    else{

        $annee = $_POST['annee'];

        $sql = "SELECT b.nom_boutique,
                       z.type_zone,
                       p.nom_perso,
                       p.prenom_perso,
                       SUM(c.montant) AS chiffre_affaires
                FROM ca c JOIN boutique b ON c.nom_boutique = b.nom_boutique
                JOIN personnel p ON b.id_perso = p.id_perso
                JOIN zone z ON b.id_zone = z.id_zone
                WHERE TO_CHAR(c.date_ca,'YYYY') = :annee GROUP BY b.nom_boutique,
                    z.type_zone,
                    p.nom_perso,
                    p.prenom_perso";

        $stid = oci_parse($conn,$sql);

        oci_bind_by_name($stid, ":annee", $annee);

        oci_execute($stid);

        $rows = [];

        while($row = oci_fetch_array($stid, OCI_ASSOC)){
            $rows[] = $row;
        }

        if(count($rows) > 0){

            echo "<table border='1'>";
            echo "<tr>
            <th>Année</th>
            <th>Boutique</th>
            <th>Zone</th>
            <th>Responsable</th>
            <th>Chiffre d'affaires</th>
            </tr>";

            foreach($rows as $row){

                echo "<tr>";
                echo "<td>".$annee."</td>";
                echo "<td>".$row['NOM_BOUTIQUE']."</td>";
                echo "<td>".$row['TYPE_ZONE']."</td>";
                echo "<td>".$row['PRENOM_PERSO']." ".$row['NOM_PERSO']."</td>";
                echo "<td>".$row['CHIFFRE_AFFAIRES']."</td>";
                echo "</tr>";
            }

            echo "</table>";

        }else{
            echo "<p>Aucun chiffre d'affaire pour cette année</p>";
        }

    }
}
?>
