<?php
session_start();
require_once '../../../core/dbsys.ini';

if (!isset($_SESSION['reset_user_id'])) {
    header("Location: forgot_password.php");
    exit;
}

$message = "";
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $new_pass = $_POST['password'];
    $confirm_pass = $_POST['confirm_password'];

    if ($new_pass === $confirm_pass) {
        // Store password as plain text (not secure for production)
        $stmt = $db->prepare("UPDATE dbpis_useraccounts 
                              SET password = ?, otp_code = NULL, otp_expiry = NULL 
                              WHERE uaid = ?");
        $stmt->execute([$new_pass, $_SESSION['reset_user_id']]);

        unset($_SESSION['reset_user_id'], $_SESSION['temp_username']);
        $message = "<span style='color:green;'>Password reset successfully. <a href='index.php'>Login</a></span>";
    } else {
        $message = "<span style='color:red;'>Passwords do not match.</span>";
    }
}
?>
<!DOCTYPE html>
<html>
<head>
    <title>Reset Password</title>
</head>
<body>
    <?php if ($message) echo $message; ?>
    <form method="POST">
        <label>New Password:</label>
        <input type="password" name="password" required><br>
        <label>Confirm Password:</label>
        <input type="password" name="confirm_password" required><br>
        <button type="submit">Reset Password</button>
    </form>
</body>
</html>
