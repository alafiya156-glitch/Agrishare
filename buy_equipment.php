<?php
include "db.php";
$result = mysqli_query($conn, "SELECT * FROM equipment");
?>

<!DOCTYPE html>
<html>
<head>
    <title>Buy Equipment - AgriShare</title>
    <style>
        body { font-family: Arial; background:#f4f6f8; }
        .container { width:90%; margin:auto; }
        .card {
            width:260px;
            background:#fff;
            border-radius:10px;
            padding:15px;
            margin:15px;
            float:left;
            box-shadow:0 4px 10px rgba(0,0,0,0.1);
            text-align:center;
        }
        .card img {
            width:100%;
            height:160px;
            object-fit:cover;
            border-radius:8px;
        }
        .btn {
            background:#2e7d32;
            color:white;
            padding:10px 15px;
            text-decoration:none;
            border-radius:6px;
            display:inline-block;
            margin-top:10px;
        }
    </style>
</head>
<body>

<h2 style="text-align:center;">Available Equipment for Purchase</h2>

<div class="container">
<?php
if (mysqli_num_rows($result) == 0) {
    echo "<p>No equipment available.</p>";
}

while ($row = mysqli_fetch_assoc($result)) {

    $img = $row['image'];
    if ($img == "" || !file_exists($img)) {
        $img = "images/default_equipment.png";
    }
?>
    <div class="card">
        <img src="<?php echo $img; ?>">
        <h3><?php echo $row['name']; ?></h3>
        <p><b>Price:</b> ₹<?php echo $row['buy_price']; ?></p>

        <a class="btn"
           href="buy_now.php?equipment_id=<?php echo $row['equipment_id']; ?>">
           Buy Now
        </a>
    </div>
<?php } ?>
</div>

</body>
</html>
