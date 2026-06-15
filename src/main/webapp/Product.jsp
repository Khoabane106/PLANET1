<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<%

Connection con =
        DBConnection.getConnection();

String sql =
        "SELECT * FROM products";

PreparedStatement ps =
        con.prepareStatement(sql);

ResultSet rs =
        ps.executeQuery();

%>

<!DOCTYPE html>

<html>

<head>

<title>

Manage Products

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

    padding:30px;
}

/* PAGE TITLE */
h1{

    text-align:center;

    font-size:42px;

    margin-bottom:30px;

    color:#00ff88;

    letter-spacing:2px;

    text-shadow:
    0 0 15px rgba(0,255,100,0.7);
}

/* ADD PRODUCT BUTTON */
a{

    display:inline-block;

    margin-bottom:25px;

    padding:14px 25px;

    background:
    linear-gradient(
    45deg,
    #00c853,
    #009624
    );

    color:white;

    text-decoration:none;

    border-radius:12px;

    font-weight:bold;

    transition:0.3s;

    box-shadow:
    0 0 12px rgba(0,255,100,0.3);
}

/* BUTTON HOVER */
a:hover{

    transform:scale(1.05);

    box-shadow:
    0 0 18px rgba(0,255,100,0.7);
}

/* TABLE */
table{

    width:100%;

    border-collapse:collapse;

    background:rgba(255,255,255,0.08);

    backdrop-filter:blur(10px);

    border-radius:20px;

    overflow:hidden;

    box-shadow:
    0 0 25px rgba(0,0,0,0.5);
}

/* HEADERS */
th{

    padding:18px;

    background:
    linear-gradient(
    45deg,
    #00c853,
    #009624
    );

    color:white;

    text-transform:uppercase;

    letter-spacing:1px;

    font-size:15px;
}

/* TABLE DATA */
td{

    padding:18px;

    text-align:center;

    border-bottom:
    1px solid rgba(255,255,255,0.08);

    font-size:15px;
}

/* ROW HOVER */
tr:hover{

    background:
    rgba(255,255,255,0.05);

    transition:0.3s;
}

/* PRODUCT IMAGE */
img{

    width:90px;
    height:90px;

    object-fit:cover;

    border-radius:15px;

    border:3px solid #00ff88;

    box-shadow:
    0 0 15px rgba(0,255,100,0.5);
}

/* PRICE COLUMN */
td:nth-child(5){

    color:#00ff88;

    font-weight:bold;

    font-size:18px;
}

/* QUANTITY COLUMN */
td:nth-child(6){

    font-weight:bold;

    color:#ffc107;
}

/* MOBILE RESPONSIVE */
@media(max-width:768px){

    body{
        padding:10px;
    }

    h1{
        font-size:28px;
    }

    table{
        font-size:12px;
    }

    th,td{
        padding:10px;
    }

    img{
        width:60px;
        height:60px;
    }

    a{
        width:100%;
        text-align:center;
    }
}

</style>

</head>

<body>

<h1>

Products

</h1>

<a href="addProduct.jsp">

Add Product

</a>

<br><br>

<table>

<tr>

<th>ID</th>
<th>Image</th>
<th>Name</th>
<th>Size</th>
<th>Price</th>
<th>Quantity</th>

</tr>

<%

while(rs.next()){

%>

<tr>

<td>

<%= rs.getInt("id") %>

</td>

<td>

<img src="<%= rs.getString("image") %>">
</td>

<td>

<%= rs.getString("name") %>

</td>

<td>

<%= rs.getString("size") %>

</td>

<td>

M<%= rs.getDouble("price") %>

</td>

<td>

<%= rs.getInt("quantity") %>

</td>

</tr>

<%

}

%>

</table>

</body>

</html>