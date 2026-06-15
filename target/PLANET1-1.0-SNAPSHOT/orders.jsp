<%@ page import="java.util.List" %>
<%@ page import="model.Order" %>

<!DOCTYPE html>

<html>

<head>

<title>My Orders</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{

    font-family:Arial, sans-serif;

    background:
    linear-gradient(
    rgba(0,0,0,0.75),
    rgba(0,0,0,0.75)
    ),

    url("images/cv.PNG");

    background-size:cover;
    background-position:center;
    background-attachment:fixed;

    color:white;

    padding:40px;
}

/* PAGE TITLE */
h2{

    text-align:center;

    font-size:42px;

    margin-bottom:40px;

    letter-spacing:2px;

    text-shadow:
    0 0 15px rgba(0,0,0,0.7);
}

/* TABLE */
table{

    width:95%;

    margin:auto;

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

    background:
    linear-gradient(
    45deg,
    #00c853,
    #009624
    );

    padding:18px;

    font-size:18px;

    letter-spacing:1px;

    text-transform:uppercase;
}

/* TABLE DATA */
td{

    padding:18px;

    text-align:center;

    border-bottom:
    1px solid rgba(255,255,255,0.08);

    font-size:16px;
}

/* ROW HOVER */
tr:hover{

    background:
    rgba(255,255,255,0.05);

    transition:0.3s;
}

/* STATUS COLORS */
td:nth-child(3){

    font-weight:bold;
}

/* READY */
td:nth-child(3):contains("Ready"){

    color:#00ff88;
}

/* PENDING */
td:nth-child(3):contains("Pending"){

    color:orange;
}

/* UNAVAILABLE */
td:nth-child(3):contains("Unavailable"){

    color:red;
}

/* TOTAL COLUMN */
td:nth-child(4){

    color:#00ff88;

    font-weight:bold;

    font-size:18px;
}

/* EMPTY TABLE MESSAGE */
.empty{

    width:80%;

    margin:50px auto;

    padding:30px;

    text-align:center;

    background:rgba(255,255,255,0.08);

    backdrop-filter:blur(8px);

    border-radius:15px;

    font-size:22px;

    box-shadow:
    0 0 20px rgba(0,0,0,0.4);
}

/* MOBILE RESPONSIVE */
@media(max-width:768px){

    body{
        padding:10px;
    }

    h2{
        font-size:30px;
    }

    table{
        width:100%;
        font-size:14px;
    }

    th,td{
        padding:10px;
    }
}

</style>

</head>

<body>

<h2>

My Orders

</h2>

<table>

<tr>

<th>ID</th>
<th>Date</th>
<th>Status</th>
<th>Total</th>
<th>Estimated Time</th>

</tr>

<%

List<Order> orders =
(List<Order>)
request.getAttribute(
        "orders"
);

if(orders != null){

for(Order order : orders){

%>

<tr>

<td>

<%= order.getId() %>

</td>

<td>

<%= order.getCreatedAt() %>

</td>

<td>

<%= order.getOrderStatus() %>

</td>

<td>

M<%= order.getTotal() %>

</td>

<td>

<%= order.getEstimatedTime() %>

</td>

</tr>

<%

}

}

%>

</table>

</body>

</html>