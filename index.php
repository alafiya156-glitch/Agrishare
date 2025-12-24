<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Welcome to AgriShare</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #d5f3d8, #f0f7f4);
            text-align: center;
            padding: 80px;
        }
        h1 {
            color: #2d572c;
            font-size: 2.5em;
        }
        .menu {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            margin-top: 50px;
            gap: 25px;
        }
        .card {
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 6px 10px rgba(0,0,0,0.1);
            width: 250px;
            padding: 30px 20px;
            text-align: center;
            transition: 0.3s;
        }
        .card:hover { transform: translateY(-4px); }
        .card img {
            width: 100%;
            height: 150px;
            border-radius: 10px;
            object-fit: cover;
        }
        a {
            display: inline-block;
            margin-top: 12px;
            padding: 10px 20px;
            background-color: #27ae60;
            color: white;
            text-decoration: none;
            border-radius: 8px;
        }
        a:hover { background-color: #1e8449; }
    </style>
</head>
<body>
    <h1>Welcome to AgriShare</h1>
    <div class="menu">
        <div class="card">
            <img src="images/rent.jpg" alt="Rent">
            <h3>Rent Equipment</h3>
            <a href="rent_equipment.php">View Rent</a>
        </div>
        <div class="card">
            <img src="images/buy.jpg" alt="Buy">
            <h3>Buy Equipment</h3>
            <a href="buy_equipment.php">View Buy</a>
        </div>
        <div class="card">
            <img src="images/seeds.jpg" alt="Seeds">
            <h3>Seeds</h3>
            <a href="view_seeds.php">View Seeds</a>
        </div>
    </div>
</body>
</html>
