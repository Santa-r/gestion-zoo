<?php
session_start();
require_once("connexion.php");

if(!isset($_SESSION['user'])){
    header("Location: login.php");
    exit;
}

$message = "";

if(isset($_POST['ancien'], $_POST['nouveau'], $_POST['confirm'])){

    $ancien = $_POST['ancien'];
    $nouveau = $_POST['nouveau'];
    $confirm = $_POST['confirm'];

    $sql = "SELECT mdp FROM personnel WHERE id_perso = :id";
    $stid = oci_parse($conn,$sql);
    oci_bind_by_name($stid, ":id", $_SESSION['user']);
    oci_execute($stid);

    $row = oci_fetch_array($stid, OCI_ASSOC);

    if($row && password_verify($ancien, $row['MDP'])){

        if($nouveau == $confirm){

            $hash = password_hash($nouveau, PASSWORD_DEFAULT);

            $sql = "UPDATE personnel SET mdp = :mdp WHERE id_perso = :id";
            $stid = oci_parse($conn,$sql);

            oci_bind_by_name($stid, ":mdp", $hash);
            oci_bind_by_name($stid, ":id", $_SESSION['user']);

            if(oci_execute($stid)){
                $message = "<p class='message'>Mot de passe modifié avec succès</p>";
            } else {
                $message = "<p class='error'>Erreur lors de la modification</p>";
            }

        } else {
            $message = "<p class='error'>Les mots de passe ne correspondent pas</p>";
        }

    } else {
        $message = "<p class='error'>Ancien mot de passe incorrect</p>";
    }
}
?>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Changer mot de passe</title>
<link rel="stylesheet" href="style_mdp.css?v=1">
</head>

<body>

<div class="container">

<h2>Changer mon mot de passe</h2>

<form method="POST">

<input type="password" name="ancien" placeholder="Ancien mot de passe" required>

<input type="password" name="nouveau" placeholder="Nouveau mot de passe" required>

<input type="password" name="confirm" placeholder="Confirmer le mot de passe" required>

<input type="submit" value="Modifier">

</form>

<?php echo $message; ?>

<a href="accueil.php">Retour</a>

</div>

</body>
</html>
