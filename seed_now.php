<?php
include "connection.php";
session_start();

/* ---------- SAFETY CHECK ---------- */
if (!isset($_GET['seed_id'])) {
    die("No seed selected.");
}

$seed_id = intval($_GET['seed_id']);
$user_id = 1; // replace with $_SESSION['user_id'] after login

/* ---------- FETCH SEED ---------- */
$seed_sql = "SELECT * FROM seeds WHERE seed_id = ?";
$stmt = $conn->prepare($seed_sql);
$stmt->bind_param("i", $seed_id);
$stmt->execute();
$seed = $stmt->get_result()->fetch_assoc();

if (!$seed) {
    die("Seed not found.");
}

/* ---------- FORM SUBMIT ---------- */
if ($_SERVER["REQUEST_METHOD"] === "POST") {

    $buyer_name    = $_POST['buyer_name'];
    $buyer_contact = $_POST['buyer_contact'];
    $quantity      = intval($_POST['quantity']);

    $total_price = floatval($seed['price']) * $quantity;
    $payment_status = "Paid";
    $qr_code = "images/qr_payment.png";

    /* ---------- INSERT ORDER ---------- */
    $insert = $conn->prepare(
        "INSERT INTO seed_orders
        (user_id, seed_id, seed_name, buyer_name, buyer_contact, quantity, total_price, payment_status, qr_code)
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)"
    );

    // ✅ EXACT MATCH: 9 columns = 9 types = 9 variables
    $insert->bind_param(
        "iisssids s",
        $user_id,
        $seed_id,
        $seed['seed_name'],
        $buyer_name,
        $buyer_contact,
        $quantity,
        $total_price,
        $payment_status,
        $qr_code
    );

    $insert->execute();
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Payment Success</title>
        <style>
            body { font-family: Arial; background:#f4f6f9; text-align:center; }
            .card {
                width:420px;
                margin:60px auto;
                padding:25px;
                background:#fff;
                box-shadow:0 0 12px rgba(0,0,0,0.1);
                border-radius:10px;
            }
            img { margin-top:15px; }
        </style>
    </head>
    <body>

    <div class="card">
        <h2>✅ Payment Successful</h2>
        <p><strong>Seed:</strong> <?= $seed['seed_name'] ?></p>
        <p><strong>Buyer:</strong> <?= $buyer_name ?></p>
        <p><strong>Quantity:</strong> <?= $quantity ?></p>
        <p><strong>Total Paid:</strong> ₹<?= $total_price ?></p>

        <h3>Scan QR</h3>
        <img src="images/qr_payment.png" width="220">

        <br><br>
        <a href="dashboard.php">← Back to Dashboard</a>
    </div>

    </body>
    </html>
    <?php
    exit;
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Buy Seed</title>
    <style>
        body { font-family: Arial; background:#eef1f5; }
        .container {
            width:450px;
            margin:50px auto;
            background:#fff;
            padding:25px;
            border-radius:10px;
            box-shadow:0 0 10px rgba(0,0,0,0.1);
        }
        img { width:100%; height:220px; object-fit:cover; }
        input, button {
            width:100%;
            padding:10px;
            margin-top:10px;
        }
        button { background:#28a745; color:#fff; border:none; }
    </style>
</head>
<body>

<div class="container">
    <img src="<?= $seed['image']; ?>">
    <h2><?= $seed['seed_name']; ?></h2>
    <p>Price: ₹<?= $seed['price']; ?> / unit</p>

    <form method="post">
        <input type="text" name="buyer_name" placeholder="Your Name" required>
        <input type="text" name="buyer_contact" placeholder="Contact Number" required>
        <input type="number" name="quantity" min="1" required>
        <button type="submit">Proceed to Payment</button>
    </form>
</div>

</body>
</html>
