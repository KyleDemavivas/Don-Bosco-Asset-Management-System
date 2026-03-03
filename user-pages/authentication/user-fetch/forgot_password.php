<?php
session_start();
require __DIR__ . '/PHPMailer/src/Exception.php';
require __DIR__ . '/PHPMailer/src/PHPMailer.php';
require __DIR__ . '/PHPMailer/src/SMTP.php';

use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;

require_once '../../../core/dbsys.ini';

$step = 1; // 1 = enter username, 2 = enter OTP, 3 = reset password

// If OTP request form submitted
if (isset($_POST['request_otp'])) {
    $username = trim($_POST['username']);
    $stmt = $db->prepare("
        SELECT ua.uaid, ua.name AS staff_id, ua.username, 
               s.firstname, s.midname, s.surname, s.extension, s.staff_email
        FROM dbpis_useraccounts ua
        LEFT JOIN dbpis_staff s ON ua.name = s.staff_id
        WHERE ua.username = ?
    ");
    $stmt->execute([$username]);
    $user = $stmt->fetch(PDO::FETCH_ASSOC);

    if ($user && !empty($user['staff_email'])) {
        $otp = rand(100000, 999999);
        $_SESSION['otp'] = $otp;
        $_SESSION['otp_username'] = $username;
        $_SESSION['otp_expiry'] = time() + 300; // 5 minutes

        // Send OTP via PHPMailer
        $mail = new PHPMailer(true);
        try {
            $mail->isSMTP();
            $mail->Host       = 'smtp.gmail.com';
            $mail->SMTPAuth   = true;
            $mail->Username   = 'gnsantiago@donbosco.edu.ph';
            $mail->Password   = 'zsul puaq orqx ypst';
            $mail->SMTPSecure = PHPMailer::ENCRYPTION_STARTTLS;
            $mail->Port       = 587;

            $mail->setFrom('your_email@gmail.com', 'DBPIS System');
            $mail->addAddress($user['staff_email']);
            $mail->isHTML(true);
            $mail->Subject = 'Your OTP Code';
            $mail->Body    = "Your OTP code is: <b>$otp</b>. It expires in 5 minutes.";

            $mail->send();
            $_SESSION['success_message'] = "OTP has been sent to your email.";
            $step = 2;
        } catch (Exception $e) {
            $_SESSION['error_message'] = "Mailer Error: {$mail->ErrorInfo}";
        }
    } else {
        $_SESSION['error_message'] = "Username not found or no email associated.";
    }
}

// If OTP verification form submitted
if (isset($_POST['verify_otp'])) {
    $entered_otp = trim($_POST['otp']);
    if (isset($_SESSION['otp'], $_SESSION['otp_expiry']) && time() < $_SESSION['otp_expiry']) {
        if ($entered_otp == $_SESSION['otp']) {
            $_SESSION['success_message'] = "OTP verified. You may now reset your password.";
            $step = 3;
        } else {
            $_SESSION['error_message'] = "Invalid OTP.";
            $step = 2;
        }
    } else {
        $_SESSION['error_message'] = "OTP expired. Please request again.";
        $step = 1;
    }
}

// If password reset form submitted
if (isset($_POST['reset_password'])) {
    $new_password = $_POST['new_password']; // store as plain text for now
    $username = $_SESSION['otp_username'] ?? null;
    if ($username) {
        $stmt = $db->prepare("UPDATE dbpis_useraccounts SET password = ? WHERE username = ?");
        if ($stmt->execute([$new_password, $username])) {
            $_SESSION['success_message'] = "Password updated successfully.";
            unset($_SESSION['otp'], $_SESSION['otp_expiry'], $_SESSION['otp_username']);
            $step = 1;
        } else {
            $_SESSION['error_message'] = "Password update failed.";
        }
    }
}
?>
<html lang="en">
  <head>
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover"/>
    <meta http-equiv="X-UA-Compatible" content="ie=edge"/>
    <title>Forgot password - Tabler - Premium and Open Source dashboard template with responsive and high quality UI.</title>
    <!-- CSS files -->
    <link href="../../../dist/css/tabler.min.css?1692870487" rel="stylesheet"/>
    <link href="../../../dist/css/tabler-flags.min.css?1692870487" rel="stylesheet"/>
    <link href="../../../dist/css/tabler-payments.min.css?1692870487" rel="stylesheet"/>
    <link href="../../../dist/css/tabler-vendors.min.css?1692870487" rel="stylesheet"/>
    <link href="../../../dist/css/demo.min.css?1692870487" rel="stylesheet"/>
    <style>
      @import url('https://rsms.me/inter/inter.css');
      :root {
      	--tblr-font-sans-serif: 'Inter Var', -apple-system, BlinkMacSystemFont, San Francisco, Segoe UI, Roboto, Helvetica Neue, sans-serif;
      }
      body {
      	font-feature-settings: "cv03", "cv04", "cv11";
      }
    </style>
<body class="d-flex flex-column">
<script src="../../../dist/js/demo-theme.min.js"></script>
<div class="page page-center">
    <div class="container container-tight py-4">


        <?php if(isset($_SESSION['error_message'])): ?>
            <div class="alert alert-danger"><?php echo $_SESSION['error_message']; unset($_SESSION['error_message']); ?></div>
        <?php endif; ?>
        <?php if(isset($_SESSION['success_message'])): ?>
            <div class="alert alert-success"><?php echo $_SESSION['success_message']; unset($_SESSION['success_message']); ?></div>
        <?php endif; ?>

        <form class="card card-md" method="POST" autocomplete="off">
            <div class="card-body">
                <?php if($step === 1): ?>
                    <h2 class="card-title text-center mb-4"><img src="../../../static/dbclogo.png" width="110" height="32" alt="DBPIS" class="navbar-brand-image"> &nbsp;Forgot Password</h2>
                    <p class="text-secondary mb-4">Enter your username to receive an OTP by email.</p>
                    <div class="mb-3">
                        <label class="form-label">Username</label>
                        <input type="text" class="form-control" name="username" placeholder="Enter username" required>
                    </div>
                    <div class="form-footer">
                        <button type="submit" name="request_otp" class="btn btn-primary w-100">Send OTP</button>
                    </div>

                <?php elseif($step === 2): ?>
                    <h2 class="card-title text-center mb-4">Verify OTP</h2>
                    <p class="text-secondary mb-4">Enter the 6-digit code sent to your email.</p>
                    <div class="mb-3">
                        <label class="form-label">OTP Code</label>
                        <input type="text" class="form-control" name="otp" maxlength="6" required>
                    </div>
                    <div class="form-footer">
                        <button type="submit" name="verify_otp" class="btn btn-success w-100">Verify OTP</button>
                    </div>

                <?php elseif($step === 3): ?>
                    <h2 class="card-title text-center mb-4">Reset Password</h2>
                    <p class="text-secondary mb-4">Enter your new password below.</p>
                    <div class="mb-3">
                        <label class="form-label">New Password</label>
                        <input type="password" class="form-control" name="new_password" required>
                    </div>
                    <div class="form-footer">
                        <button type="submit" name="reset_password" class="btn btn-warning w-100">Reset Password</button>
                    </div>
                <?php endif; ?>
            </div>
        </form>

        <div class="text-center text-secondary mt-3">
            Forget it? <a href="../">Back to sign in</a>
        </div>
    </div>
</div>
<script src="../../../dist/js/tabler.min.js" defer></script>
<script src="../../../dist/js/demo.min.js" defer></script>
</body>
</html>
