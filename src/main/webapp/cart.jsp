<%@ page import="java.util.List" %>
<%@ page import="model.CartItem" %>

<!DOCTYPE html>

<html>

<head>

<title>Shopping Cart</title>

<style>

body{
    margin:0;
    padding:40px;
    font-family:Arial, sans-serif;

    background:
    linear-gradient(
    rgba(0,0,0,0.7),
    rgba(0,0,0,0.7)
    ),

    url("images/cv.PNG");

    background-size:cover;
    background-position:center;
    background-attachment:fixed;

    color:white;
}

/* PAGE TITLE */
h2{
    text-align:center;
    font-size:38px;
    margin-bottom:30px;

    letter-spacing:2px;
    text-shadow:0 0 10px rgba(0,0,0,0.8);
}

/* TABLE */
table{
    width:90%;
    margin:auto;

    border-collapse:collapse;

    background:rgba(255,255,255,0.08);

    backdrop-filter:blur(8px);

    border-radius:15px;
    overflow:hidden;

    box-shadow:0 0 25px rgba(0,0,0,0.5);
}

/* TABLE HEADERS */
th{
    background:rgba(0,128,0,0.7);

    padding:18px;

    font-size:18px;
    letter-spacing:1px;
}

/* TABLE DATA */
td{
    padding:18px;
    text-align:center;

    border-bottom:1px solid rgba(255,255,255,0.1);
}

/* ROW HOVER EFFECT */
tr:hover{
    background:rgba(255,255,255,0.05);
    transition:0.3s;
}

/* GRAND TOTAL ROW */
tr:last-child{
    background:rgba(0,128,0,0.2);
    font-weight:bold;
    font-size:18px;
}

/* FORM */
form{
    width:350px;
    margin:40px auto;

    background:rgba(255,255,255,0.08);

    padding:25px;

    border-radius:15px;

    backdrop-filter:blur(8px);

    box-shadow:0 0 20px rgba(0,0,0,0.4);

    text-align:center;
}

/* LABEL */
label{
    font-size:18px;
    display:block;
    margin-bottom:15px;
}

/* SELECT */
select{
    width:100%;
    padding:12px;

    border:none;
    border-radius:8px;

    background:rgba(255,255,255,0.15);
    color:white;

    outline:none;

    font-size:16px;
}

/* OPTIONS */
option{
    color:black;
}

/* BUTTON */
button{
    width:100%;
    padding:14px;

    margin-top:20px;

    border:none;
    border-radius:10px;

    background:linear-gradient(
    45deg,
    #00c853,
    #009624
    );

    color:white;

    font-size:18px;
    font-weight:bold;

    cursor:pointer;

    transition:0.3s;
}

/* BUTTON HOVER */
button:hover{
    transform:scale(1.03);

    box-shadow:
    0 0 15px rgba(0,255,100,0.7);
}

/* MOBILE RESPONSIVE */
@media(max-width:768px){

    body{
        padding:10px;
    }

    table{
        width:100%;
        font-size:14px;
    }

    form{
        width:90%;
    }

    th,td{
        padding:10px;
    }
}

</style>

</head>

<body>

<h2>

Shopping Cart

</h2>

<table>

<tr>

<th>Product</th>
<th>Size</th>
<th>Price</th>
<th>Quantity</th>
<th>Total</th>

</tr>

<%

double grandTotal = 0;

List<CartItem> cart =
(List<CartItem>)
session.getAttribute("cart");

if(cart != null){

for(CartItem item : cart){

double total =
item.getPrice()
*
item.getQuantity();

grandTotal += total;

%>

<tr>

<td>

<%= item.getProductName() %>

</td>

<td>

<%= item.getSize() %>

</td>

<td>

M <%= item.getPrice() %>

</td>

<td>

<%= item.getQuantity() %>

</td>

<td>

M <%= total %>

</td>

</tr>

<%

}

}

%>

<tr>

<td colspan="4">

Grand Total

</td>

<td>

M<%= grandTotal %>

</td>

</tr>

</table>

<br>

<form action="<%= request.getContextPath() %>/placeOrder" method="post">

<label>

Order Type

</label>

<select name="orderType">

<option>

Pickup

</option>

<option>

Delivery

</option>

</select>

<br><br>

<button type="submit">

Place Order

</button>

</form>

</body>

</html>