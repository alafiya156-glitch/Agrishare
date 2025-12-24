<?php
session_start();
if(!isset($_SESSION['user_id'])){
    header("Location: login.php");
    exit;
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Agrishare Dashboard</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap" rel="stylesheet">
    <style>
        * { box-sizing: border-box; margin:0; padding:0; font-family: 'Roboto', sans-serif; }
        body { background: #f0f4f8; }

        .header {
            background: linear-gradient(90deg, #2d6a4f, #40916c);
            color: #fff;
            padding: 30px;
            text-align: center;
            font-size: 32px;
            font-weight: bold;
            letter-spacing: 1px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.2);
        }

        .container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 30px;
            padding: 50px;
            max-width: 1200px;
            margin: auto;
        }

        .card {
            background: #fff;
            border-radius: 20px;
            padding: 40px 20px;
            text-align: center;
            box-shadow: 0 6px 20px rgba(0,0,0,0.15);
            transition: transform 0.3s, box-shadow 0.3s;
            cursor: pointer;
        }

        .card:hover {
            transform: translateY(-10px);
            box-shadow: 0 12px 25px rgba(0,0,0,0.25);
        }

        .card h3 {
            color: #1b4332;
            font-size: 22px;
            margin-bottom: 15px;
        }

        .card a {
            display: inline-block;
            padding: 10px 25px;
            background: #2d6a4f;
            color: #fff;
            text-decoration: none;
            border-radius: 10px;
            font-weight: bold;
            transition: background 0.3s;
        }

        .card a:hover {
            background: #40916c;
        }

        @media(max-width:768px){
            .container { padding: 30px; gap: 20px; }
            .card { padding: 30px 15px; }
        }
    </style>
</head>
<body>
    <div class="header">Agrishare Dashboard</div>

    <div class="container">
        <div class="card">
            <h3>Rent Equipment</h3>
            <a href="rent_equipment.php">Go</a>
        </div>
        <div class="card">
            <h3>Buy Equipment</h3>
            <a href="buy_equipment.php">Go</a>
        </div>
        <div class="card">
            <h3>Seeds</h3>
            <a href="seed_list.php">Seeds</a>

        </div>
        <div class="card">
            <h3>Logout</h3>
            <a href="logout.php">Logout</a>
        </div>
    </div>
</body>
</html>
