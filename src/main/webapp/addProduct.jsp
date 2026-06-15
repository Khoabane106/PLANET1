<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>

<html>

<head>

<title>Add Product</title>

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
    rgba(0,0,0,0.8),
    rgba(0,0,0,0.8)
    ),

    url("images/cv.PNG");

    background-size:cover;
    background-position:center;
    background-attachment:fixed;
}

/* FORM CONTAINER */
.container{

    width:550px;

    background:rgba(255,255,255,0.08);

    backdrop-filter:blur(10px);

    border-radius:20px;

    padding:35px;

    color:white;

    box-shadow:
    0 0 30px rgba(0,0,0,0.5);

    animation:fadeIn 1s ease;
}

/* TITLE */
h2{

    text-align:center;

    margin-bottom:30px;

    font-size:36px;

    color:#00ff88;

    letter-spacing:2px;

    text-shadow:
    0 0 15px rgba(0,255,100,0.6);
}

/* INPUTS + TEXTAREA */
input,
textarea{

    width:100%;

    padding:14px;

    margin-top:12px;
    margin-bottom:18px;

    border:none;

    border-radius:12px;

    outline:none;

    font-size:15px;

    color:white;

    background:
    rgba(255,255,255,0.10);

    border:
    1px solid rgba(255,255,255,0.15);

    transition:0.3s;
}

/* PLACEHOLDER */
input::placeholder,
textarea::placeholder{

    color:rgba(255,255,255,0.7);
}

/* INPUT FOCUS */
input:focus,
textarea:focus{

    border:
    1px solid #00ff88;

    box-shadow:
    0 0 12px rgba(0,255,100,0.4);
}

/* TEXTAREA */
textarea{

    resize:none;

    height:120px;
}

/* FILE INPUT */
input[type="file"]{

    padding:12px;

    cursor:pointer;
}

/* BUTTON */
button{

    width:100%;

    padding:16px;

    border:none;

    border-radius:14px;

    font-size:17px;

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
    0 0 15px rgba(0,255,100,0.4);
}

/* BUTTON HOVER */
button:hover{

    transform:scale(1.03);

    box-shadow:
    0 0 22px rgba(0,255,100,0.7);
}

/* FADE ANIMATION */
@keyframes fadeIn{

    from{
        opacity:0;
        transform:translateY(30px);
    }

    to{
        opacity:1;
        transform:translateY(0);
    }
}

/* MOBILE */
@media(max-width:768px){

    .container{

        width:90%;

        padding:25px;
    }

    h2{

        font-size:28px;
    }
}
</style>

</head>

<body>

<div class="container">

<h2>Add Product</h2>

<form action="<%= request.getContextPath() %>/addProduct"
      method="post"
      enctype="multipart/form-data">

<input type="text"
       name="name"
       placeholder="Product Name"
       required>

<textarea name="description"
          placeholder="Description"
          required></textarea>

<input type="text"
       name="size"
       placeholder="Size"
       required>

<input type="number"
       step="0.01"
       name="price"
       placeholder="Price"
       required>

<input type="number"
       name="quantity"
       placeholder="Quantity"
       required>

<input type="file"
       name="image"
       required>

<button type="submit">

Save Product

</button>

</form>

</div>

</body>

</html>