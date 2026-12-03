<?php
session_start();
require_once("connexion.php");

if(!isset($_SESSION['user'])){
    header("Location: login.php");
    exit;
}

$role = $_SESSION['role'];

if($role != "Dirigeant"){
    header("Location: accueil.php");
    exit;
}

$message = "";

//SUPPRESSION
if(isset($_POST['supprimer'])){
    $id_perso = $_POST['id_perso'];
    $sql = "DELETE FROM personnel WHERE id_perso = :id_perso";
    $stid = oci_parse($conn, $sql);
    oci_bind_by_name($stid, ":id_perso", $id_perso);
    if(oci_execute($stid)){
        $message = "Employé supprimé avec succès.";
    } else {
        $err = oci_error($stid);
        $message = "Erreur : " . htmlspecialchars($err['message']);
    }
}

//AJOUT
if(isset($_POST['ajouter'])){
    $id_perso    = strtoupper(trim($_POST['id_perso']));
    $type_emploi = trim($_POST['type_emploi']);
    $nom         = trim($_POST['nom_perso']);
    $prenom      = trim($_POST['prenom_perso']);
    $mdp         = trim($_POST['mdp']);
    $manage      = strtoupper(trim($_POST['manage']));
    $remplace    = strtoupper(trim($_POST['remplace']));
    $id_zone     = strtoupper(trim($_POST['id_zone']));

    $erreur = "";

    if(!preg_match('/^PER\d{4}$/', $id_perso)) $erreur = "Format ID Personnel invalide (ex: PER0001).";
    if(empty($nom)) $erreur = "Nom obligatoire.";
    if(empty($prenom)) $erreur = "Prénom obligatoire.";
    if(empty($mdp)) $erreur = "Mot de passe obligatoire.";
    if(!preg_match('/^PER\d{4}$/', $manage)) $erreur = "Format ID Manager invalide (ex: PER0001).";
    if(!empty($remplace) && !preg_match('/^PER\d{4}$/', $remplace)) $erreur = "Format ID Remplace invalide (ex: PER0001).";
    if(!empty($id_zone) && !preg_match('/^ZON\d{4}$/', $id_zone)) $erreur = "Format ID Zone invalide (ex: ZON0001).";

    if($erreur){
        $message = $erreur;
    } else {
        $mdp_hash = password_hash($mdp, PASSWORD_DEFAULT);
        $remplace_val = empty($remplace) ? null : $remplace;
        $id_zone_val  = empty($id_zone) ? null : $id_zone;

        $sql = "INSERT INTO personnel (id_perso, type_emploi, nom_perso, prenom_perso, mdp, manage, remplace, id_zone)
                VALUES (:id_perso, :type_emploi, :nom, :prenom, :mdp, :manage, :remplace, :id_zone)";
        $stid = oci_parse($conn, $sql);
        oci_bind_by_name($stid, ":id_perso",    $id_perso);
        oci_bind_by_name($stid, ":type_emploi", $type_emploi);
        oci_bind_by_name($stid, ":nom",         $nom);
        oci_bind_by_name($stid, ":prenom",      $prenom);
        oci_bind_by_name($stid, ":mdp",         $mdp_hash);
        oci_bind_by_name($stid, ":manage",      $manage);
        oci_bind_by_name($stid, ":remplace",    $remplace_val);
        oci_bind_by_name($stid, ":id_zone",     $id_zone_val);
        if(oci_execute($stid)){
            $message = "Employé ajouté avec succès.";
        } else {
            $err = oci_error($stid);
            $message = "Erreur : " . htmlspecialchars($err['message']);
        }
    }
}

//MODIFICATION
if(isset($_POST['modifier'])){
    $id_perso    = trim($_POST['id_perso']);
    $type_emploi = trim($_POST['type_emploi']);
    $nom         = trim($_POST['nom_perso']);
    $prenom      = trim($_POST['prenom_perso']);
    $manage      = strtoupper(trim($_POST['manage']));
    $remplace    = strtoupper(trim($_POST['remplace']));
    $id_zone     = strtoupper(trim($_POST['id_zone']));

    $erreur = "";
    if(empty($nom)) $erreur = "Nom obligatoire.";
    if(empty($prenom)) $erreur = "Prénom obligatoire.";
    if(!preg_match('/^PER\d{4}$/', $manage)) $erreur = "Format ID Manager invalide (ex: PER0001).";
    if(!empty($remplace) && !preg_match('/^PER\d{4}$/', $remplace)) $erreur = "Format ID Remplace invalide (ex: PER0001).";
    if(!empty($id_zone) && !preg_match('/^ZON\d{4}$/', $id_zone)) $erreur = "Format ID Zone invalide (ex: PER0001).";

    if($erreur){
        $message = $erreur;
    } else {
        $remplace_val = empty($remplace) ? null : $remplace;
        $id_zone_val  = empty($id_zone) ? null : $id_zone;

        $sql = "UPDATE personnel SET
                    type_emploi = :type_emploi,
                    nom_perso   = :nom,
                    prenom_perso = :prenom,
                    manage      = :manage,
                    remplace    = :remplace,
                    id_zone     = :id_zone
                WHERE id_perso = :id_perso";
        $stid = oci_parse($conn, $sql);
        oci_bind_by_name($stid, ":type_emploi", $type_emploi);
        oci_bind_by_name($stid, ":nom",         $nom);
        oci_bind_by_name($stid, ":prenom",      $prenom);
        oci_bind_by_name($stid, ":manage",      $manage);
        oci_bind_by_name($stid, ":remplace",    $remplace_val);
        oci_bind_by_name($stid, ":id_zone",     $id_zone_val);
        oci_bind_by_name($stid, ":id_perso",    $id_perso);
        if(oci_execute($stid)){
            $message = "Employé modifié avec succès.";
        } else {
            $err = oci_error($stid);
            $message = "Erreur : " . htmlspecialchars($err['message']);
        }
    }
}


$sql_liste = "SELECT id_perso, type_emploi, nom_perso, prenom_perso, manage, remplace, id_zone FROM personnel ORDER BY nom_perso";
$stid_liste = oci_parse($conn, $sql_liste);
oci_execute($stid_liste);
?>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gestion du personnel</title>
    <link rel="stylesheet" href="style_gestion.css?v=1">
</head>
<body>

<div class="container">
    <h2>Gestion du personnel</h2>
   

    <?php if($message){ ?>
        <p class="message"><?php echo htmlspecialchars($message); ?></p>
    <?php } ?>

  
    <h3>Ajouter un employé</h3>
    <form method="POST">
        <input type="text" name="id_perso" placeholder="ID Personnel (ex: PER0001)" maxlength="7" required>
        <select name="type_emploi" required>
            <option value="">-- Type emploi --</option>
            <option value="Dirigeant">Dirigeant</option>
            <option value="Soigneur Chef">Soigneur Chef</option>
            <option value="Soigneur">Soigneur</option>
            <option value="Veterinaire">Vétérinaire</option>
            <option value="Entretien">Entretien</option>
            <option value="Technique">Technique</option>
            <option value="Boutique">Boutique</option>
            <option value="Comptable">Comptable</option>
            <option value="Gestionnaire">Gestionnaire</option>
        </select>
        <input type="text" name="nom_perso" placeholder="Nom" maxlength="20" required>
        <input type="text" name="prenom_perso" placeholder="Prénom" maxlength="20" required>
        <input type="text" name="mdp" placeholder="Mot de passe" required>
        <input type="text" name="manage" placeholder="ID Manager (ex: PER0001)" maxlength="7" required>
        <input type="text" name="remplace" placeholder="ID Remplace (optionnel)" maxlength="7">
        <input type="text" name="id_zone" placeholder="ID Zone (optionnel, ex: ZON0001)" maxlength="7">
        <input type="submit" name="ajouter" value="Ajouter">
    </form>
    <br><br>
    <a href="accueil.php" class="btn-retour">🌿 Retour accueil</a>
    <hr>
    


   
    <h3>Liste du personnel</h3>
    <table>
        <tr>
            <th>ID</th>
            <th>Type emploi</th>
            <th>Nom</th>
            <th>Prénom</th>
            <th>Manager</th>
            <th>Remplace</th>
            <th>Zone</th>
            <th>Actions</th>
        </tr>

        <?php while($row = oci_fetch_array($stid_liste, OCI_ASSOC)){ ?>
        <tr>
            <form method="POST">
            <input type="hidden" name="id_perso" value="<?php echo $row['ID_PERSO']; ?>">
            <td><?php echo htmlspecialchars(trim($row['ID_PERSO'])); ?></td>
            <td>
                <select name="type_emploi">
                    <?php
                    $types = ["Dirigeant","Soigneur Chef","Soigneur","Veterinaire","Entretien","Technique","Boutique","Comptable","Gestionnaire"];
                    foreach($types as $t){
                        $selected = trim($row['TYPE_EMPLOI']) == $t ? "selected" : "";
                        echo "<option value='$t' $selected>$t</option>";
                    }
                    ?>
                </select>
            </td>
            <td><input type="text" name="nom_perso" value="<?php echo htmlspecialchars(trim($row['NOM_PERSO'])); ?>" maxlength="20"></td>
            <td><input type="text" name="prenom_perso" value="<?php echo htmlspecialchars(trim($row['PRENOM_PERSO'])); ?>" maxlength="20"></td>
            <td><input type="text" name="manage" value="<?php echo htmlspecialchars(trim($row['MANAGE'] ?? '')); ?>" maxlength="7"></td>
            <td><input type="text" name="remplace" value="<?php echo htmlspecialchars(trim($row['REMPLACE'] ?? '')); ?>" maxlength="7"></td>
            <td><input type="text" name="id_zone" value="<?php echo htmlspecialchars(trim($row['ID_ZONE'] ?? '')); ?>" maxlength="7"></td>
            <td>
                <input type="submit" name="modifier" value="Modifier">
                <input type="submit" name="supprimer" value="Supprimer" onclick="return confirm('Supprimer cet employé ?')">
            </td>
            </form>
        </tr>
        <?php } ?>
    </table>
</div>

</body>
</html>