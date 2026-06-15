<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<%

Connection con =
        DBConnection.getConnection();

String sql =
        "SELECT * FROM users "
                + "ORDER BY id DESC";

PreparedStatement ps =
        con.prepareStatement(sql);

ResultSet rs =
        ps.executeQuery();

%>


<!DOCTYPE html>

<html>

<head>

<title>

Manage Users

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

    margin-bottom:35px;

    color:#00ff88;

    letter-spacing:2px;

    text-shadow:
    0 0 15px rgba(0,255,100,0.6);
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

/* TABLE HEADERS */
th{

    padding:18px;

    background:
    linear-gradient(
    45deg,
    #00c853,
    #009624
    );

    color:white;

    font-size:16px;

    letter-spacing:1px;

    text-transform:uppercase;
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

/* PROFILE IMAGE */
img{

    width:75px;
    height:75px;

    object-fit:cover;

    border-radius:50%;

    border:3px solid #00ff88;

    box-shadow:
    0 0 15px rgba(0,255,100,0.5);
}

/* STATUS */
td:nth-child(7){

    font-weight:bold;

    color:orange;
}

/* FORM */
form{

    display:flex;

    justify-content:center;

    gap:10px;

    flex-wrap:wrap;
}

/* BUTTONS */
button{

    padding:10px 18px;

    border:none;

    border-radius:10px;

    color:white;

    font-weight:bold;

    cursor:pointer;

    transition:0.3s;
}

/* APPROVE */
.approve{

    background:
    linear-gradient(
    45deg,
    #00c853,
    #009624
    );
}

/* APPROVE HOVER */
.approve:hover{

    transform:scale(1.05);

    box-shadow:
    0 0 15px rgba(0,255,100,0.7);
}

/* DECLINE */
.decline{

    background:
    linear-gradient(
    45deg,
    #ff1744,
    #d50000
    );
}

/* DECLINE HOVER */
.decline:hover{

    transform:scale(1.05);

    box-shadow:
    0 0 15px rgba(255,0,0,0.7);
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
        width:55px;
        height:55px;
    }

    form{
        flex-direction:column;
    }

    button{
        width:100%;
    }
}

</style>

</head>

<body>

<h1>

Registered Users

</h1>

<table>

<tr>

<th>ID</th>
<th>Photo</th>
<th>Name</th>
<th>Email</th>
<th>Phone</th>
<th>Location</th>
<th>Status</th>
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

<img src="<%= rs.getString("Image") %>"></td>

<td>

<%= rs.getString("fullname") %>

</td>

<td>

<%= rs.getString("email") %>

</td>

<td>

<%= rs.getString("phone") %>

</td>

<td>

<%= rs.getString("location") %>

</td>

<td>

<%= rs.getString("status") %>

</td>

<td>

<form action="<%= request.getContextPath() %>/approveUser"
      method="post">

<input type="hidden"
       name="userId"
       value="<%= rs.getInt("id") %>">

<button class="approve"
        type="submit"
        name="action"
        value="approve">

Approve

</button>

<button class="decline"
        type="submit"
        name="action"
        value="decline">

Decline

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