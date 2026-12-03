<?php
session_start();
require_once("connexion.php");
?>
<link rel="stylesheet" href="style_recherche.css?v=1">


<div class="container">
<h2>Chiffre d'affaires mensuel</h2>

<form method="POST">

Année : <select name="annee"> <option value="">Choisir une année</option> <option value="2024">2024</option> <option value="2025">2025</option> <option value="2026">2026</option> </select>

<br><br>

Mois : <select name="mois"> <option value="">Choisir un mois</option> <option value="01">Janvier</option> <option value="02">Février</option> <option value="03">Mars</option> <option value="04">Avril</option> <option value="05">Mai</option> <option value="06">Juin</option> <option value="07">Juillet</option> <option value="08">Août</option> <option value="09">Septembre</option> <option value="10">Octobre</option> <option value="11">Novembre</option> <option value="12">Décembre</option> </select>

<br><br>

<input type="submit" value="Rechercher">

<br><br> <a href="accueil.php">Retour accueil</a>

</form>

<?php

if(isset($_POST['annee']) || isset($_POST['mois'])){

    if(empty($_POST['annee']) || empty($_POST['mois'])){
        echo "<p style='color:red;'>Veuillez choisir une année et un mois</p>";
    }
    else{

        $annee = $_POST['annee'];
        $mois = $_POST['mois'];

        $sql = "SELECT b.nom_boutique,
                       z.type_zone,
                       p.nom_perso,
                       p.prenom_perso,
                       SUM(c.montant) AS chiffre_affaires
                FROM ca c JOIN boutique b ON c.nom_boutique = b.nom_boutique
                JOIN personnel p ON b.id_perso = p.id_perso
                JOIN zone z ON b.id_zone = z.id_zone
                WHERE TO_CHAR(c.date_ca,'YYYY') = :annee
                AND TO_CHAR(c.date_ca,'MM') = :mois GROUP BY b.nom_boutique,
                    z.type_zone,
                    p.nom_perso,
                    p.prenom_perso";

        $stid = oci_parse($conn,$sql);

        oci_bind_by_name($stid, ":annee", $annee);
        oci_bind_by_name($stid, ":mois", $mois);

        oci_execute($stid);

        $rows = [];

        while($row = oci_fetch_array($stid, OCI_ASSOC)){
            $rows[] = $row;
        }

        if(count($rows) > 0){

            echo "<table border='1'>";
            echo "<tr>
            <th>Année</th>
            <th>Mois</th>
            <th>Boutique</th>
            <th>Zone</th>
            <th>Responsable</th>
            <th>Chiffre d'affaires</th>
            </tr>";

            foreach($rows as $row){

                echo "<tr>";
                echo "<td>".$annee."</td>";
                echo "<td>".$mois."</td>";
                echo "<td>".$row['NOM_BOUTIQUE']."</td>";
                echo "<td>".$row['TYPE_ZONE']."</td>";
                echo "<td>".$row['PRENOM_PERSO']." ".$row['NOM_PERSO']."</td>";
                echo "<td>".$row['CHIFFRE_AFFAIRES']."</td>";
                echo "</tr>";
            }

            echo "</table>";

        }else{
            echo "<p>Aucun chiffre d'affaire pour cette période</p>";
        }

    }
}
?>
