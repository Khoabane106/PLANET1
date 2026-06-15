<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>

<head>

<title>Pending Approval</title>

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
    background-attachment:fixed;
}

/* MAIN CONTAINER */
.container{

    width:550px;

    background:rgba(255,255,255,0.08);

    backdrop-filter:blur(10px);

    border-radius:20px;

    padding:40px;

    text-align:center;

    color:white;

    box-shadow:
    0 0 30px rgba(0,0,0,0.5);

    animation:fadeIn 1s ease;
}

/* ICON */
.icon{

    font-size:80px;

    margin-bottom:20px;

    color:orange;

    text-shadow:
    0 0 15px rgba(255,165,0,0.8);
}

/* TITLE */
h2{

    font-size:36px;

    margin-bottom:25px;

    color:orange;

    letter-spacing:1px;
}

/* PARAGRAPHS */
p{

    font-size:18px;

    line-height:1.8;

    margin-bottom:15px;

    color:#ddd;
}

/* LINK BUTTON */
a{

    display:inline-block;

    margin-top:25px;

    padding:14px 28px;

    border-radius:10px;

    text-decoration:none;

    color:white;

    font-weight:bold;

    background:
    linear-gradient(
    45deg,
    #ff9800,
    #f57c00
    );

    transition:0.3s;
}

/* HOVER EFFECT */
a:hover{

    transform:scale(1.05);

    box-shadow:
    0 0 15px rgba(255,165,0,0.7);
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

    p{
        font-size:16px;
    }
}

</style>

</head>

<body>

<div class="container">

<h2>Account Pending Approval</h2>

<p>

Your registration has been received.

</p>

<p>

Approval will be completed within
10 minutes.

</p>

<p>

You will receive an email notification
once your account is approved.

</p>

<a href="login.jsp">

Back To Login

</a>

</div>

</body>

</html>