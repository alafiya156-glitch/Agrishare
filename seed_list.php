<?php
include 'connection.php';
$result = $conn->query("SELECT * FROM seeds WHERE status='available'");
?>

<!DOCTYPE html>
<html>
<head>
<title>Available Seeds | AgriShare</title>
<style>
body { font-family: Arial; background:#f4f6f8; }
.grid { display:grid; grid-template-columns:repeat(auto-fit,minmax(250px,1fr)); gap:20px; }
.card {
    background:#fff; padding:15px; border-radius:10px;
    box-shadow:0 4px 10px rgba(0,0,0,.1); text-align:center;
}
.card img { width:100%; height:180px; object-fit:cover; }
.btn {
    background:#2e7d32; color:white; padding:10px;
    text-decoration:none; border-radius:6px; display:inline-block;
}
</style>
</head>

<body>
<h2>🌱 Available Seeds</h2>

<div class="grid">
<?php while($row = $result->fetch_assoc()): ?>
<div class="card">
    <img src="<?= $row['image'] ?>">
    <h3><?= $row['seed_name'] ?></h3>
    <p>₹<?= $row['price_per_kg'] ?> per Kg</p>
    <a class="btn" href="seed_now.php?seed_id=<?= $row['seed_id'] ?>">Buy Seed</a>
</div>
<?php endwhile; ?>
</div>

</body>
</html>
