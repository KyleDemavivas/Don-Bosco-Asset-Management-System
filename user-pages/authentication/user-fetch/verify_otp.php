<?php
session_start();
require_once '../../../core/dbsys.ini';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $otp = $_POST['otp'];

    $stmt = $db->prepare("SELECT * FROM dbpis_password_resets WHERE otp_code = ? AND expires_at >= NOW()");
    $stmt->execute([$otp]);
    $record = $stmt->fetch(PDO::FETCH_ASSOC);

    if (!$record) {
        $_SESSION['error_message'] = "Invalid or expired OTP.";
        header("Location: verify_otp.php");
        exit();
    }

    // OTP is valid, store uaid in session for reset
    $_SESSION['uaid_reset'] = $record['uaid'];
    header("Location: reset_password.php");
    exit();
}
?>

<!DOCTYPE html>
<html>
<head><title>Verify OTP</title></head>
<body>
<?php if(isset($_SESSION['error_message'])): ?>
    <div><?php echo $_SESSION['error_message']; unset($_SESSION['error_message']); ?></div>
<?php endif; ?>

<form method="POST" action="">
    <label>Enter OTP:</label>
    <input type="text" name="otp" required>
    <button type="submit">Verify OTP</button>
</form>
</body>
</html>
