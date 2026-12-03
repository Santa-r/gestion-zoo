<?php
session_start();
require_once("connexion.php");

if(!isset($_SESSION['user'])){
header("Location: login.php");
exit;
}

$id = $_SESSION['user'];

$sql = "SELECT nom_perso, prenom_perso, type_emploi FROM personnel WHERE id_perso = :id";

$stid = oci_parse($conn,$sql);

oci_bind_by_name($stid, ":id", $id);

oci_execute($stid);

$row = oci_fetch_array($stid, OCI_ASSOC);
$type = trim($row['TYPE_EMPLOI']);
$_SESSION['role'] = $type;
?>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Menu</title>
<link rel="stylesheet" href="style_accueil.css?v=1">

</head>
<body>

<div class="navbar">
   <div class="logo">
     <img src="img/logo.png" alt="ZooLand">
   </div>


<div class="menu">

    <?php if($type == "Dirigeant"){ ?>

    <div class="menu-item"> Animaux
        <div class="dropdown">
            <a href="recherche_animal.php">Rechercher un animal</a>
            <a href="recherche_soins_animal.php">Rechercher les soins d'un animal</a>
            <a href="compatibilite_especes.php">Rechercher compatibilité des espèces</a>
            <a href="gestion_animal.php">Gérer les animaux</a>

        </div>
    </div>

    <div class="menu-item"> Personnel
        <div class="dropdown">
            <a href="recherche_personnel.php">Rechercher un employé</a>
            <a href="historique_emploi.php">Rechercher l'historique d'un employé</a>
            <a href="gestion_personnel.php">Gérer le personnel</a>
        </div>
    </div>

    <div class="menu-item"> Zones
        <div class="dropdown">
            <a href="recherche_zone.php">Rechercher une zone</a>
        </div>
    </div>

    <div class="menu-item"> Installations
        <div class="dropdown">
            <a href="recherche_enclos.php">Rechercher un enclos</a>
            <a href="recherche_travaux.php">Rechercher des travaux</a>
        </div>
    </div>

    <div class="menu-item"> Finance
        <div class="dropdown">
            <a href="ca_mensuel.php">Rechercher le CA mensuel</a>
            <a href="ca_annuel.php">Rechercher le CA annuel</a>
        </div>
    </div>

    <?php } ?>


    <?php if($type == "Gestionnaire"){ ?>

    <div class="menu-item"> Recherche Personnel
        <div class="dropdown">
            <a href="recherche_personnel.php">Rechercher un employé</a>
            <a href="historique_emploi.php">Rechercher l'historique d'un employé</a>
        </div>
    </div>

    <div class="menu-item"> Recherche Zones
        <div class="dropdown">
            <a href="recherche_zone.php">Rechercher une zone</a>
        </div>
    </div>

    <?php } ?>


    <?php if($type == "Soigneur Chef" || $type == "Veterinaire"){ ?>

    <div class="menu-item"> Recherche Animaux
        <div class="dropdown">
            <a href="recherche_animal.php">Rechercher un animal</a>
            <a href="recherche_soins_animal.php">Rechercher les soins</a>
            <a href="compatibilite_especes.php">Rechercher compatibilité des espèces</a>
            <a href="gestion_animal.php">Gérer les animaux</a>
        </div>
    </div>

    <?php } ?>

    <?php if($type == "Soigneur"){ ?>

    <div class="menu-item"> Recherche Animaux
        <div class="dropdown">
            <a href="recherche_animal.php">Rechercher un animal</a>
            <a href="recherche_soins_animal.php">Rechercher les soins</a>
            <a href="compatibilite_especes.php">Rechercher compatibilité des espèces</a>
        </div>
    </div>

    <?php } ?>

    <?php if($type == "Technique" || $type == "Entretien"){ ?>

    <div class="menu-item"> Recherche Installations
        <div class="dropdown">
            <a href="recherche_zone.php">Rechercher une zone</a>
        </div>
    </div>

    <?php } ?>


    <?php if($type == "Boutique" || $type == "Comptable"){ ?>

    <div class="menu-item"> Recherche Finance
        <div class="dropdown">
            <a href="ca_mensuel.php">Rechercher le CA mensuel</a>
            <a href="ca_annuel.php">Rechercher le CA annuel</a>
        </div>
    </div>

    <?php } ?>

</div>


</div>

<div class="container">
    <h2>Bienvenue <?php echo $row['PRENOM_PERSO']." ".$row['NOM_PERSO']; ?></h2>
    <p>Type emploi : <?php echo $type; ?></p>


<form action="recherche_globale.php" method="GET" class="search-box">
    <input type="text" name="recherche" placeholder="Rechercher...">
</form>

</div>

<div class="footer">
    <a href="change_mdp.php">
        <img src="img/mdp.png" alt="">
        Changer mot de passe
    </a>

    <a href="logout.php">
        <img src="img/logout.png" alt="">
        Déconnexion
    </a>
</div>
</body>
</html>