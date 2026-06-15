<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>Planet - Register</title>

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

    width:500px;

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

    font-size:34px;

    margin-bottom:25px;

    color:#00ff88;

    letter-spacing:2px;

    text-shadow:
    0 0 15px rgba(0,255,100,0.6);
}

/* INPUTS */
input{

    width:100%;

    padding:14px;

    margin-top:10px;
    margin-bottom:16px;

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
input::placeholder{

    color:rgba(255,255,255,0.7);
}

/* FOCUS EFFECT */
input:focus{

    border:
    1px solid #00ff88;

    box-shadow:
    0 0 12px rgba(0,255,100,0.4);
}

/* FILE INPUT */
input[type="file"]{

    cursor:pointer;
}

/* LABEL */
label{

    display:block;

    margin-top:10px;

    margin-bottom:5px;

    color:#ddd;

    font-size:14px;
}

/* BUTTON */
button{

    width:100%;

    padding:16px;

    margin-top:10px;

    border:none;

    border-radius:14px;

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
    0 0 15px rgba(0,255,100,0.4);
}

/* BUTTON HOVER */
button:hover{

    transform:scale(1.03);

    box-shadow:
    0 0 22px rgba(0,255,100,0.7);
}

/* LINK */
a{

    display:block;

    text-align:center;

    margin-top:15px;

    color:#00ff88;

    text-decoration:none;

    transition:0.3s;
}

a:hover{

    color:white;

    text-shadow:
    0 0 10px rgba(0,255,100,0.6);
}

/* ANIMATION */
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

<form action="register"
      method="post"
      enctype="multipart/form-data">

    <input type="text" name="fullname" placeholder="Full Name" required><br>
    <input type="text" name="phone" placeholder="Phone" required><br>
    <input type="email" name="email" placeholder="Email" required><br>
    <input type="text" name="location" placeholder="Location" required><br>
    <input type="password" name="password" placeholder="Password" required><br>

    <input type="file" name="image" required><br>

    <button type="submit">Register</button>

</form>

</body>
</html>

</body>
</html>