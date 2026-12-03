<?php
session_start();
require_once("connexion.php");
?>
<link rel="stylesheet" href="style_recherche.css?v=1">


<div class="container">
    
<h2>Historique des emplois d'un employé</h2>

<form method="POST">

ID employé : <input type="text" name="id_perso"><br><br>

Nom : <input type="text" name="nom"><br><br>

Prénom : <input type="text" name="prenom"><br><br>

<input type="submit" value="Rechercher">

<br><br> <a href="accueil.php">Retour accueil</a>

</form>

<?php

if(isset($_POST['id_perso']) || isset($_POST['nom']) || isset($_POST['prenom'])){

    if(empty($_POST['id_perso']) && empty($_POST['nom']) && empty($_POST['prenom'])){
        echo "<p style='color:red;'>Veuillez remplir au moins un champ</p>";
    }
    else{

        $sql = "SELECT p.nom_perso,
                       p.prenom_perso,
                       c.emploi,
                       c.date_debut,
                       c.salaire
                FROM personnel p JOIN contrat c ON p.id_perso = c.id_perso";

        $conditions = [];

        if(!empty($_POST['id_perso'])){
            $conditions[] = "p.id_perso = :id";
        }

        if(!empty($_POST['nom'])){
            $conditions[] = "LOWER(p.nom_perso) LIKE LOWER(:nom)";
        }

        if(!empty($_POST['prenom'])){
            $conditions[] = "LOWER(p.prenom_perso) LIKE LOWER(:prenom)";
        }

        $sql .= " WHERE " . implode(" AND ", $conditions) . " ORDER BY c.date_debut";

        $stid = oci_parse($conn,$sql);

        if(!empty($_POST['id_perso'])){
            $id = trim($_POST['id_perso']);
            oci_bind_by_name($stid, ":id", $id);
        }

        if(!empty($_POST['nom'])){
            $nom = "%".$_POST['nom']."%";
            oci_bind_by_name($stid, ":nom", $nom);
        }

        if(!empty($_POST['prenom'])){
            $prenom = "%".$_POST['prenom']."%";
            oci_bind_by_name($stid, ":prenom", $prenom);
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
            <th>Prénom</th>
            <th>Emploi</th>
            <th>Date début</th>
            <th>Salaire</th>
            </tr>";

            foreach($rows as $row){

                echo "<tr>";
                echo "<td>".$row['NOM_PERSO']."</td>";
                echo "<td>".$row['PRENOM_PERSO']."</td>";
                echo "<td>".$row['EMPLOI']."</td>";
                echo "<td>".$row['DATE_DEBUT']."</td>";
                echo "<td>".$row['SALAIRE']."</td>";
                echo "</tr>";
            }

            echo "</table>";

        }else{
            echo "<p>Aucun historique trouvé</p>";
        }

    }
}
?>
