<%@ page import="java.util.List" %>
<%@ page import="model.Product" %>
<%@ page import="model.User" %>

<%
User user = (User) session.getAttribute("user");

if (user == null) {
    response.sendRedirect("login.jsp");
    return;
}

List<Product> products =
(List<Product>) request.getAttribute("products");
%>

<!DOCTYPE html>
<html>

<head>
<title>Planet Products</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{
    font-family:Arial, sans-serif;

    background:
    linear-gradient(rgba(0,0,0,0.75), rgba(0,0,0,0.75)),
    url("images/cv.PNG");

    background-size:cover;
    background-position:center;
    background-attachment:fixed;

    color:white;
}

/* HEADER */
.header{
    width:100%;
    background:rgba(0,0,0,0.6);
    backdrop-filter:blur(10px);
    padding:20px 40px;

    display:flex;
    justify-content:space-between;
    align-items:center;

    position:sticky;
    top:0;
    z-index:1000;

    box-shadow:0 5px 20px rgba(0,0,0,0.4);
}

/* PROFILE */
.profile-section{
    display:flex;
    align-items:center;
    gap:15px;
}

.profile-section img{
    width:70px;
    height:70px;
    border-radius:50%;
    object-fit:cover;
    border:3px solid #00ff88;
    box-shadow:0 0 15px rgba(0,255,136,0.7);
}

.profile-section h2{
    font-size:24px;
    font-weight:bold;
}

/* NAVIGATION BUTTONS */
.nav-links{
    display:flex;
    gap:12px;
    flex-wrap:wrap;
}

.nav-links a{
    color:white;
    text-decoration:none;
    padding:10px 16px;
    border-radius:10px;
    font-weight:bold;

    background:rgba(255,255,255,0.10);
    transition:0.3s;

    display:inline-block;
}

.nav-links a:hover{
    background:#00c853;
    transform:translateY(-2px);
    box-shadow:0 0 12px rgba(0,255,100,0.7);
}

/* CONTAINER */
.container{
    width:95%;
    margin:40px auto;
}

/* TITLE */
.container h2{
    text-align:center;
    font-size:40px;
    margin-bottom:40px;
}

/* PRODUCT CARD */
.product{
    width:320px;
    display:inline-block;
    vertical-align:top;

    margin:20px;

    background:rgba(255,255,255,0.08);
    backdrop-filter:blur(10px);

    border-radius:20px;
    overflow:hidden;

    transition:0.4s;

    box-shadow:0 0 20px rgba(0,0,0,0.4);
}

.product:hover{
    transform:translateY(-10px);
    box-shadow:0 0 25px rgba(0,255,100,0.5);
}

.product img{
    width:100%;
    height:250px;
    object-fit:cover;
}

.product h3{
    font-size:26px;
    margin:15px;
    color:#00ff88;
}

.product p{
    margin:12px 15px;
    line-height:1.5;
}

.price{
    font-size:28px;
    color:#00ff88;
    font-weight:bold;
}

/* INPUT */
.quantity{
    width:90%;
    margin:15px auto;
    display:block;
    padding:12px;

    border:none;
    border-radius:10px;

    background:rgba(255,255,255,0.12);
    color:white;
}

/* BUTTON */
button{
    width:90%;
    margin:15px auto 20px auto;
    display:block;

    padding:14px;
    border:none;
    border-radius:12px;

    background:linear-gradient(45deg, #00c853, #009624);

    color:white;
    font-size:18px;
    font-weight:bold;

    cursor:pointer;
    transition:0.3s;
}

button:hover{
    transform:scale(1.03);
    box-shadow:0 0 15px rgba(0,255,100,0.8);
}

/* EMPTY */
.empty{
    background:rgba(255,255,255,0.08);
    padding:30px;
    border-radius:15px;
    text-align:center;
}

/* MOBILE */
@media(max-width:768px){
    .header{
        flex-direction:column;
        gap:20px;
    }

    .product{
        width:100%;
        margin:20px 0;
    }

    .container h2{
        font-size:30px;
    }
}
</style>
</head>

<body>

<div class="header">

    <div class="profile-section">
        <img src="<%= user.getImage() %>">
        <h2>Welcome <%= user.getFullname() %></h2>
    </div>

    <div class="nav-links">
        <a href="products">Products</a>
        <a href="cart.jsp">View Cart</a>
        <a href="<%= request.getContextPath() %>/myOrders">My Orders</a>
        <a href="logout">Logout</a>
    </div>

</div>

<div class="container">

    <h2>Available Products</h2>

<%
if (products != null && !products.isEmpty()) {
    for (Product p : products) {
%>

<div class="product">

    <img src="<%= p.getImage() %>">

    <h3><%= p.getName() %></h3>

    <p><%= p.getDescription() %></p>

    <p>Size: <b><%= p.getSize() %></b></p>

    <p class="price">M<%= p.getPrice() %></p>

    <p>Available Quantity: <%= p.getQuantity() %></p>

    <form action="cart" method="post">

        <input type="hidden" name="productId" value="<%= p.getId() %>">

        <input type="number" name="quantity"
               min="1"
               max="<%= p.getQuantity() %>"
               value="1"
               required>

        <button type="submit">Add To Cart</button>

    </form>

</div>

<%
    }
} else {
%>

<div class="empty">
    No products available
</div>

<%
}
%>

</div>

</body>
</html>