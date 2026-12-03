<?php
session_start();
require_once("connexion.php");

if(!isset($_SESSION['user'])){
    header("Location: login.php");
    exit;
}

$role = $_SESSION['role'];
$roles_autorises = ["Dirigeant", "Soigneur Chef", "Veterinaire"];

if(!in_array($role, $roles_autorises)){
    header("Location: accueil.php");
    exit;
}

$message = "";

//SUPPRESSION
if(isset($_POST['supprimer'])){
    $id_rfid = $_POST['id_rfid'];
    $sql = "DELETE FROM animal WHERE id_rfid = :id_rfid";
    $stid = oci_parse($conn, $sql);
    oci_bind_by_name($stid, ":id_rfid", $id_rfid);
    if(oci_execute($stid)){
        $message = "Animal supprimé avec succès.";
    } else {
        $message = "Erreur lors de la suppression.";
    }
}

//AJOUT
if(isset($_POST['ajouter'])){
    $id_rfid     = trim($_POST['id_rfid']);
    $nom         = trim($_POST['nom_animal']);
    $date_nais   = trim($_POST['date_naissance']);
    $poids       = trim($_POST['poids']);
    $regime      = trim($_POST['regime']);
    $id_espece   = strtoupper(trim($_POST['id_espece']));
    $id_enclos   = strtoupper(trim($_POST['id_enclos']));
    $id_perso    = strtoupper(trim($_POST['id_perso']));

    $erreur = "";

    if(!is_numeric($id_rfid)) $erreur = "ID RFID invalide.";
    if(!preg_match('/^ESP\d{4}$/', $id_espece)) $erreur = "Format ID Espèce invalide (ex: ESP0001).";
    if(!preg_match('/^ENC\d{4}$/', $id_enclos)) $erreur = "Format ID Enclos invalide (ex: ENC0001).";
    if(!preg_match('/^PER\d{4}$/', $id_perso)) $erreur = "Format ID Personnel invalide (ex: PER0001).";
    if(!is_numeric($poids)) $erreur = "Poids invalide.";

    if($erreur){
        $message = $erreur;
    } else {
        $sql = "INSERT INTO animal (id_rfid, nom_animal, date_naissance, poids, regime, id_espece, id_enclos, id_perso)
                VALUES (:id_rfid, :nom, TO_DATE(:date_nais, 'YYYY-MM-DD'), :poids, :regime, :id_espece, :id_enclos, :id_perso)";
        $stid = oci_parse($conn, $sql);
        oci_bind_by_name($stid, ":id_rfid",   $id_rfid);
        oci_bind_by_name($stid, ":nom",        $nom);
        oci_bind_by_name($stid, ":date_nais",  $date_nais);
        oci_bind_by_name($stid, ":poids",      $poids);
        oci_bind_by_name($stid, ":regime",     $regime);
        oci_bind_by_name($stid, ":id_espece",  $id_espece);
        oci_bind_by_name($stid, ":id_enclos",  $id_enclos);
        oci_bind_by_name($stid, ":id_perso",   $id_perso);
        if(oci_execute($stid)){
            $message = "Animal ajouté avec succès.";
        } else {
            $err = oci_error($stid);
            $message = "Erreur : " . htmlspecialchars($err['message']);
        }
    }
}

//MODIFICATION
if(isset($_POST['modifier'])){
    $id_rfid   = trim($_POST['id_rfid']);
    $nom       = trim($_POST['nom_animal']);
    $date_nais = trim($_POST['date_naissance']);
    $poids     = trim($_POST['poids']);
    $regime    = trim($_POST['regime']);
    $id_espece = strtoupper(trim($_POST['id_espece']));
    $id_enclos = strtoupper(trim($_POST['id_enclos']));
    $id_perso  = strtoupper(trim($_POST['id_perso']));

    $erreur = "";
    if(!preg_match('/^ESP\d{4}$/', $id_espece)) $erreur = "Format ID Espèce invalide (ex: ESP0001).";
    if(!preg_match('/^ENC\d{4}$/', $id_enclos)) $erreur = "Format ID Enclos invalide (ex: ENC0001).";
    if(!preg_match('/^PER\d{4}$/', $id_perso)) $erreur = "Format ID Personnel invalide (ex: PER0001).";
    if(!is_numeric($poids)) $erreur = "Poids invalide.";

    if($erreur){
        $message = $erreur;
    } else {
        $sql = "UPDATE animal SET 
                nom_animal = :nom,
                date_naissance = TO_DATE(:date_nais, 'YYYY-MM-DD'),
                poids = :poids,
                regime = :regime,
                id_espece = :id_espece,
                id_enclos = :id_enclos,
                id_perso = :id_perso WHERE id_rfid = :id_rfid";

        $stid = oci_parse($conn, $sql);
        oci_bind_by_name($stid, ":nom",       $nom);
        oci_bind_by_name($stid, ":date_nais", $date_nais);
        oci_bind_by_name($stid, ":poids",     $poids);
        oci_bind_by_name($stid, ":regime",    $regime);
        oci_bind_by_name($stid, ":id_espece", $id_espece);
        oci_bind_by_name($stid, ":id_enclos", $id_enclos);
        oci_bind_by_name($stid, ":id_perso",  $id_perso);
        oci_bind_by_name($stid, ":id_rfid",   $id_rfid);
        if(oci_execute($stid)){
            $message = "Animal modifié avec succès.";
        } else {
            $err = oci_error($stid);
            $message = "Erreur : " . htmlspecialchars($err['message']);
        }
    }
}

$sql_liste = "SELECT id_rfid, nom_animal, date_naissance, poids, regime, id_espece, id_enclos, id_perso FROM animal ORDER BY nom_animal";
$stid_liste = oci_parse($conn, $sql_liste);
oci_execute($stid_liste);
?>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gestion des animaux</title>
    <link rel="stylesheet" href="style_gestion.css?v=1">
</head>
<body>

<div class="container">
    <h2>Gestion des animaux</h2>

    <?php if($message){ ?>
        <p class="message"><?php echo htmlspecialchars($message); ?></p>
    <?php } ?>

    
    <h3>Ajouter un animal</h3>
    <form method="POST">
        <input type="number" name="id_rfid" placeholder="ID RFID" required>
        <input type="text" name="nom_animal" placeholder="Nom animal" maxlength="20" required>
        <input type="date" name="date_naissance" placeholder="Date naissance">
        <input type="number" step="0.001" name="poids" placeholder="Poids (kg)">
        <input type="text" name="regime" placeholder="Régime" maxlength="50">
        <input type="text" name="id_espece" placeholder="ID Espèce (ex: ESP0001)" maxlength="7">
        <input type="text" name="id_enclos" placeholder="ID Enclos (ex: ENC0001)" maxlength="7">
        <input type="text" name="id_perso" placeholder="ID Personnel (ex: PER0001)" maxlength="7">
        <input type="submit" name="ajouter" value="Ajouter">
    </form>
    <br><br>
    <a href="accueil.php" class="btn-retour">🌿 Retour accueil</a>
    <hr>

    <h3>Liste des animaux</h3>
    <table>
        <tr>
            <th>ID RFID</th>
            <th>Nom</th>
            <th>Date naissance</th>
            <th>Poids</th>
            <th>Régime</th>
            <th>Espèce</th>
            <th>Enclos</th>
            <th>Personnel</th>
            <th>Actions</th>
        </tr>

        <?php while($row = oci_fetch_array($stid_liste, OCI_ASSOC)){ ?>
        <tr>
            <form method="POST">
            <input type="hidden" name="id_rfid" value="<?php echo $row['ID_RFID']; ?>">
            <td><?php echo $row['ID_RFID']; ?></td>
            <td><input type="text" name="nom_animal" value="<?php echo htmlspecialchars(trim($row['NOM_ANIMAL'])); ?>" maxlength="20"></td>
            <td><input type="date" name="date_naissance" value="<?php echo $row['DATE_NAISSANCE'] ? date('Y-m-d', strtotime($row['DATE_NAISSANCE'])) : ''; ?>"></td>
            <td><input type="number" step="0.001" name="poids" value="<?php echo $row['POIDS']; ?>"></td>
            <td><input type="text" name="regime" value="<?php echo htmlspecialchars(trim($row['REGIME'])); ?>" maxlength="50"></td>
            <td><input type="text" name="id_espece" value="<?php echo htmlspecialchars(trim($row['ID_ESPECE'])); ?>" maxlength="7"></td>
            <td><input type="text" name="id_enclos" value="<?php echo htmlspecialchars(trim($row['ID_ENCLOS'])); ?>" maxlength="7"></td>
            <td><input type="text" name="id_perso" value="<?php echo htmlspecialchars(trim($row['ID_PERSO'])); ?>" maxlength="7"></td>
            <td>
                <input type="submit" name="modifier" value="Modifier">
                <input type="submit" name="supprimer" value="Supprimer" onclick="return confirm('Supprimer cet animal ?')">
            </td>
            </form>
        </tr>
        <?php } ?>
    </table>
</div>

</body>
</html>