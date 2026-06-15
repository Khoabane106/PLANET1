<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>

<html>

<head>

<title>

Order Successful

</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{

    height:100vh;

    display:flex;
    justify-content:center;
    align-items:center;

    font-family:Arial,sans-serif;

    background:
    linear-gradient(
    rgba(0,0,0,0.7),
    rgba(0,0,0,0.7)
    ),

    url("images/cv.PNG");

    background-size:cover;
    background-position:center;
}

/* CARD */
.success-box{

    width:450px;

    background:rgba(255,255,255,0.08);

    backdrop-filter:blur(10px);

    border-radius:20px;

    padding:40px;

    text-align:center;

    color:white;

    box-shadow:
    0 0 25px rgba(0,0,0,0.5);
}

/* ICON */
.check{

    font-size:80px;

    color:#00ff88;

    margin-bottom:20px;

    text-shadow:
    0 0 15px rgba(0,255,100,0.7);
}

/* TITLE */
.success-box h1{

    margin-bottom:20px;

    font-size:34px;
}

/* MESSAGE */
.success-box p{

    font-size:18px;

    line-height:1.6;

    margin-bottom:30px;

    color:#ddd;
}

/* BUTTONS */
.btn{

    display:inline-block;

    padding:14px 25px;

    margin:10px;

    border-radius:10px;

    text-decoration:none;

    color:white;

    font-weight:bold;

    transition:0.3s;
}

/* VIEW ORDERS */
.orders-btn{

    background:
    linear-gradient(
    45deg,
    #00c853,
    #009624
    );
}

/* SHOP */
.shop-btn{

    background:
    linear-gradient(
    45deg,
    #2196f3,
    #0d47a1
    );
}

/* HOVER */
.btn:hover{

    transform:scale(1.05);

    box-shadow:
    0 0 15px rgba(255,255,255,0.3);
}

</style>

</head>

<body>

<div class="success-box">

<div class="check">

✔

</div>

<h1>

Order Placed Successfully

</h1>

<p>

Your order has been received and is now being prepared.

You will receive a notification when your order is ready.

</p>

<a class="btn orders-btn"
   href="<%= request.getContextPath() %>/myOrders">

View My Orders

</a>


</div>

</body>

</html>