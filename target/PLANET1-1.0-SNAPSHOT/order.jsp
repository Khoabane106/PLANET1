<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<%

Connection con =
        DBConnection.getConnection();

String sql =
        "SELECT orders.*, users.fullname "
                + "FROM orders "
                + "INNER JOIN users "
                + "ON orders.user_id = users.id "
                + "ORDER BY orders.id DESC";

PreparedStatement ps =
        con.prepareStatement(sql);

ResultSet rs =
        ps.executeQuery();

%>

<!DOCTYPE html>

<html>

<head>

<title>

Manage Orders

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
    rgba(0,0,0,0.82),
    rgba(0,0,0,0.82)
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

    margin-bottom:35px;

    color:#00ff88;

    letter-spacing:2px;

    text-shadow:
    0 0 15px rgba(0,255,100,0.7);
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
    0 0 30px rgba(0,0,0,0.5);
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

/* TOTAL COLUMN */
td:nth-child(3){

    color:#00ff88;

    font-weight:bold;

    font-size:18px;
}

/* STATUS COLUMN */
td:nth-child(5){

    font-weight:bold;

    color:#ffc107;
}

/* INPUT FIELD */
input[type="text"]{

    width:180px;

    padding:12px;

    border:none;

    border-radius:10px;

    outline:none;

    background:
    rgba(255,255,255,0.10);

    color:white;

    border:
    1px solid rgba(255,255,255,0.15);

    transition:0.3s;
}

/* INPUT PLACEHOLDER */
input[type="text"]::placeholder{

    color:rgba(255,255,255,0.6);
}

/* INPUT FOCUS */
input[type="text"]:focus{

    border:
    1px solid #00ff88;

    box-shadow:
    0 0 12px rgba(0,255,100,0.5);
}

/* FORM */
form{

    display:flex;

    flex-direction:column;

    align-items:center;

    gap:10px;
}

/* BUTTONS */
button{

    width:160px;

    padding:12px;

    border:none;

    border-radius:12px;

    color:white;

    font-weight:bold;

    cursor:pointer;

    transition:0.3s;
}

/* ACCEPT BUTTON */
.accept{

    background:
    linear-gradient(
    45deg,
    #00c853,
    #009624
    );
}

.accept:hover{

    transform:scale(1.05);

    box-shadow:
    0 0 18px rgba(0,255,100,0.7);
}

/* REJECT BUTTON */
.reject{

    background:
    linear-gradient(
    45deg,
    #ff1744,
    #d50000
    );
}

.reject:hover{

    transform:scale(1.05);

    box-shadow:
    0 0 18px rgba(255,0,0,0.7);
}

/* READY BUTTON */
.ready{

    background:
    linear-gradient(
    45deg,
    #2979ff,
    #0d47a1
    );
}

.ready:hover{

    transform:scale(1.05);

    box-shadow:
    0 0 18px rgba(41,121,255,0.7);
}

/* MOBILE RESPONSIVE */
@media(max-width:768px){

    body{
        padding:10px;
    }

    h1{
        font-size:30px;
    }

    table{
        font-size:12px;
    }

    th,td{
        padding:10px;
    }

    button{

        width:100%;
    }

    input[type="text"]{

        width:100%;
    }
}

</style>

</head>

<body>

<h1>

Orders

</h1>

<table>

<tr>

<th>ID</th>
<th>Customer</th>
<th>Total</th>
<th>Type</th>
<th>Status</th>
<th>Estimated Time</th>
<th>Action</th>

</tr>

<%

while(rs.next()){

%>

<tr>

<td>

<%= rs.getInt("id") %>

</td>

<td>

<%= rs.getString("fullname") %>

</td>

<td>

M<%= rs.getDouble("total") %>

</td>

<td>

<%= rs.getString("pickup_delivery") %>

</td>

<td>

<%= rs.getString("order_status") %>

</td>

<td>

<%= rs.getString("estimated_time") %>

</td>

<td>

<form action="updateOrder"
      method="post">

<input type="hidden"
       name="orderId"
       value="<%= rs.getInt("id") %>">

<input type="text"
       name="estimatedTime"
       placeholder="1-2 hours">

<br><br>

<button class="accept"
        type="submit"
        name="status"
        value="Preparing">

Accept

</button>

<button class="reject"
        type="submit"
        name="status"
        value="Unavailable">

Unavailable

</button>

<button class="ready"
        type="submit"
        name="status"
        value="Ready">

Ready

</button>

</form>

</td>

</tr>

<%

}

%>

</table>

</body>

</html>