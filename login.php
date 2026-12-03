<?php
session_start();
require_once("connexion.php");

$message = "";

if(isset($_POST['login']) && isset($_POST['mdp'])){

    $login = $_POST['login'];
    $mdp = $_POST['mdp'];

    $sql = "SELECT mdp, type_emploi FROM PERSONNEL WHERE id_perso = :login";

    $stid = oci_parse($conn,$sql);
    oci_bind_by_name($stid, ":login", $login);
    oci_execute($stid);

    $row = oci_fetch_array($stid, OCI_ASSOC);

    if($row){

        $mdp_base = trim($row['MDP']);

        if(password_verify($mdp, $mdp_base) || $mdp == $mdp_base){

            $_SESSION['user'] = $login;
            $_SESSION['role'] = trim($row['TYPE_EMPLOI']);
            header("Location: accueil.php");
            exit;
        }

        $message = "Mot de passe incorrect";

    }else{
        $message = "Utilisateur inexistant";
    }
}
?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>CONNEXION</title>
    <link rel="stylesheet" href="style_login.css?v=1">
</head>

<body>
    <div class="login-box">
        <h2>CONNEXION</h2>
        <form action="login.php" method="post">
            <label for="login">Login :</label>
            <input type="text" name="login" id="login" required>

            <label for="mdp">Mot de passe :</label>
            <input type="password" name="mdp" id="mdp" required>

            <input type="submit" value="Se connecter">

            <?php
                if(isset($message)){
                echo "<br><br><p style='color:red;'>".$message."</p>";
                }
            ?>
        </form>
    </div>
</body>
</html>
