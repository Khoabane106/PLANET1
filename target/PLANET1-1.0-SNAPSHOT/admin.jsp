<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<%

Connection con =
        DBConnection.getConnection();

Statement st =
        con.createStatement();

ResultSet usersRs =
        st.executeQuery(
                "SELECT COUNT(*) FROM users"
        );

int totalUsers = 0;

if(usersRs.next()){

    totalUsers =
            usersRs.getInt(1);
}

ResultSet pendingRs =
        st.executeQuery(
                "SELECT COUNT(*) FROM users "
                + "WHERE status='Pending'"
        );

int pendingUsers = 0;

if(pendingRs.next()){

    pendingUsers =
            pendingRs.getInt(1);
}

ResultSet productRs =
        st.executeQuery(
                "SELECT COUNT(*) FROM products"
        );

int totalProducts = 0;

if(productRs.next()){

    totalProducts =
            productRs.getInt(1);
}

ResultSet orderRs =
        st.executeQuery(
                "SELECT COUNT(*) FROM orders"
        );

int totalOrders = 0;

if(orderRs.next()){

    totalOrders =
            orderRs.getInt(1);
}

%>

<!DOCTYPE html>

<html>

<head>

<title>

Planet Admin Dashboard

</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{

    font-family:Arial,sans-serif;

    background:
    linear-gradient(
    rgba(0,0,0,0.8),
    rgba(0,0,0,0.8)
    ),

    url("images/cv.PNG");

    background-size:cover;
    background-position:center;
    background-attachment:fixed;

    color:white;

    min-height:100vh;
}

/* HEADER */
.header{

    width:100%;

    padding:25px 40px;

    background:rgba(0,0,0,0.5);

    backdrop-filter:blur(10px);

    box-shadow:
    0 5px 20px rgba(0,0,0,0.5);
}

.header h1{

    font-size:38px;

    letter-spacing:2px;

    color:#00ff88;

    text-shadow:
    0 0 15px rgba(0,255,100,0.6);
}

/* MAIN CONTAINER */
.container{

    width:95%;

    margin:40px auto;

    text-align:center;
}

/* DASHBOARD CARDS */
.card{

    width:250px;

    display:inline-block;

    margin:20px;

    padding:30px;

    border-radius:20px;

    background:rgba(255,255,255,0.08);

    backdrop-filter:blur(10px);

    box-shadow:
    0 0 20px rgba(0,0,0,0.5);

    transition:0.4s;
}

/* CARD HOVER */
.card:hover{

    transform:translateY(-10px);

    box-shadow:
    0 0 25px rgba(0,255,100,0.5);
}

/* CARD NUMBERS */
.card h2{

    font-size:55px;

    margin-bottom:15px;

    color:#00ff88;

    text-shadow:
    0 0 12px rgba(0,255,100,0.7);
}

/* CARD TEXT */
.card p{

    font-size:20px;

    color:#ddd;

    letter-spacing:1px;
}

/* MENU */
.menu{

    margin-top:50px;
}

/* LINKS */
.menu a{

    text-decoration:none;
}

/* BUTTONS */
button{

    padding:16px 28px;

    margin:12px;

    border:none;

    border-radius:12px;

    font-size:16px;

    font-weight:bold;

    color:white;

    cursor:pointer;

    transition:0.3s;

    background:
    linear-gradient(
    45deg,
    #00c853,
    #009624
    );

    box-shadow:
    0 0 12px rgba(0,255,100,0.3);
}

/* BUTTON HOVER */
button:hover{

    transform:scale(1.05);

    box-shadow:
    0 0 18px rgba(0,255,100,0.7);
}

/* LOGOUT BUTTON */
.logout{

    background:
    linear-gradient(
    45deg,
    #ff1744,
    #d50000
    );
}

/* LOGOUT HOVER */
.logout:hover{

    box-shadow:
    0 0 18px rgba(255,0,0,0.7);
}

/* MOBILE RESPONSIVE */
@media(max-width:768px){

    .header{

        text-align:center;
    }

    .header h1{

        font-size:28px;
    }

    .card{

        width:90%;
        margin:20px auto;
    }

    button{

        width:90%;
    }
}

</style>

</head>

<body>

<div class="header">

<h1>

Planet Admin Dashboard

</h1>

</div>

<div class="container">

<div class="card">

<h2>

<%= totalUsers %>

</h2>

<p>

Total Users

</p>

</div>

<div class="card">

<h2>

<%= pendingUsers %>

</h2>

<p>

Pending Approvals

</p>

</div>

<div class="card">

<h2>

<%= totalProducts %>

</h2>

<p>

Products

</p>

</div>

<div class="card">

<h2>

<%= totalOrders %>

</h2>

<p>

Orders

</p>

</div>

<div class="menu">

<a href="users.jsp">

<button>

Manage Users

</button>

</a>

<a href="Product.jsp">

<button>

Manage Products

</button>

</a>

<a href="<%= request.getContextPath() %>/addProduct.jsp">
<button>

Add Product

</button>

</a>

<a href="order.jsp">

<button>

Manage Orders

</button>

</a>

<a href="logout">

<button class="logout">

Logout

</button>

</a>

</div>

</div>

</body>

</html>