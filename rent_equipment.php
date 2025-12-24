<?php
include "db.php";

$sql = "SELECT equipment_id, name, price_per_day, image 
        FROM equipment 
        WHERE category='rent' AND status='available'";
$result = $conn->query($sql);
?>

<!DOCTYPE html>
<html>
<head>
<title>Agrishare | Rent Equipment</title>
<style>
body{
    font-family: 'Segoe UI', sans-serif;
    background:#eef2f3;
}
.container{
    width:90%;
    margin:auto;
}
h2{
    text-align:center;
    margin:25px 0;
}
.grid{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(280px,1fr));
    gap:25px;
}
.card{
    background:#fff;
    border-radius:12px;
    box-shadow:0 6px 20px rgba(0,0,0,0.1);
    overflow:hidden;
    transition:transform .2s;
}
.card:hover{
    transform:translateY(-5px);
}
.card img{
    width:100%;
    height:200px;
    object-fit:cover;
}
.card-body{
    padding:15px;
    text-align:center;
}
.price{
    color:#1b5e20;
    font-weight:bold;
    margin:10px 0;
}
button{
    background:#2e7d32;
    color:#fff;
    border:none;
    padding:10px 18px;
    border-radius:6px;
    cursor:pointer;
}
button:hover{
    background:#1b5e20;
}
</style>
</head>

<body>
<div class="container">
<h2>Available Equipment for Rent</h2>

<?php if($result->num_rows>0){ ?>
<div class="grid">
<?php while($row=$result->fetch_assoc()){ ?>
<div class="card">
    <!-- ✅ IMAGE FIX -->
    <img src="<?php echo $row['image']; ?>">
    <div class="card-body">
        <h3><?php echo $row['name']; ?></h3>
        <div class="price">₹<?php echo $row['price_per_day']; ?> / day</div>
        <a href="rent_now.php?equipment_id=<?php echo $row['equipment_id']; ?>">
            <button>Rent Now</button>
        </a>
    </div>
</div>
<?php } ?>
</div>
<?php } else { ?>
<p style="text-align:center;">No equipment available.</p>
<?php } ?>
</div>
</body>
</html>
