<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Smart Parking System</title>
    <style>
        *{box-sizing:border-box}
        body{
            margin:0;
            font-family:Arial,sans-serif;
            background:linear-gradient(135deg,#dbeafe,#eff6ff);
            min-height:100vh;
            display:flex;
            align-items:center;
            justify-content:center;
        }
        .wrap{
            width:92%;
            max-width:850px;
            background:#fff;
            border-radius:22px;
            box-shadow:0 20px 50px rgba(30,64,175,.15);
            overflow:hidden;
            display:grid;
            grid-template-columns:1.2fr 1fr;
        }
        .left{
            padding:42px;
            background:linear-gradient(135deg,#2563eb,#1d4ed8);
            color:#fff;
        }
        .left h1{margin:0 0 16px;font-size:40px}
        .left p{font-size:17px;line-height:1.6;opacity:.95}
        .chips{margin-top:25px;display:flex;flex-wrap:wrap;gap:10px}
        .chip{background:rgba(255,255,255,.18);padding:10px 14px;border-radius:999px;font-size:14px}
        .right{
            padding:42px;
            display:flex;
            flex-direction:column;
            justify-content:center;
        }
        .card-title{font-size:30px;margin:0 0 10px;color:#111827}
        .card-text{color:#4b5563;line-height:1.6;margin-bottom:22px}
        .btn{
            display:block;
            width:100%;
            text-align:center;
            text-decoration:none;
            padding:14px;
            border-radius:12px;
            font-weight:bold;
            margin:8px 0;
        }
        .primary{background:#2563eb;color:#fff}
        .secondary{background:#e5e7eb;color:#111827}
        .note{margin-top:18px;color:#6b7280;font-size:14px}
        @media(max-width:760px){
            .wrap{grid-template-columns:1fr}
        }
    </style>
</head>
<body>
    <div class="wrap">
        <div class="left">
            <h1>Smart Parking</h1>
            <p>Efficient parking management system with admin and user login, vehicle-based slot selection, fee calculation, and unbooking after parking usage.</p>
            <div class="chips">
                <div class="chip">Admin Dashboard</div>
                <div class="chip">User Booking</div>
                <div class="chip">Vehicle Type Filter</div>
                <div class="chip">Fee Calculation</div>
                <div class="chip">Unbooking Feature</div>
            </div>
        </div>
        <div class="right">
            <h2 class="card-title">Welcome</h2>
            <p class="card-text">Login to continue or create a new account to book your parking slot.</p>
            <a class="btn primary" href="login.jsp">Login</a>
            <a class="btn secondary" href="register.jsp">Register</a>
        </div>
    </div>
</body>
</html>