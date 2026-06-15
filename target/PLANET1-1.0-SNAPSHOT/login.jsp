<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>

<title>Planet - Login</title>

<style>

/* BACKGROUND */
body {
    margin: 0;
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;

    background: url("images/cv.PNG") no-repeat center center fixed;
    background-size: cover;

    font-family: Arial;
}

/* LOGIN BOX */
.login-box {
    width: 350px;
    height: 420px;

    position: relative;
    border-radius: 15px;
    overflow: hidden;

    display: flex;
    justify-content: center;
    align-items: center;


    /* 🔥 LOGO FULL BACKGROUND (NO BLUR) */
    background-image: url("images/nm.png");
    background-repeat: no-repeat;
    background-position: center;

    /* IMPORTANT: prevents blur */
    background-size: 100% 100%;
}

/* LIGHT OVERLAY (controls visibility only) */
.login-box::before {
    content: "";
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;

    /* adjust visibility here */
    background: rgba(0,0,0,0.15);

    z-index: 1;
}

/* FORM */
.form-box {
    position: relative;
    z-index: 2;

    width: 80%;
    text-align: center;

    background: rgba(255, 255, 255, 0.08);

    padding: 20px;
    border-radius: 12px;

    color: white;
}

/* INPUTS */
.form-box input {
    width: 100%;
    padding: 10px;
    margin: 8px 0;

    border: 1px solid rgba(255,255,255,0.3);
    background: rgba(255,255,255,0.1);

    color: white;
    outline: none;
}

/* BUTTON */
.form-box button {
    width: 100%;
    padding: 10px;

    background: rgba(0, 128, 0, 0.4);
    border: none;

    color: white;
    cursor: pointer;
}

.form-box button:hover {
    background: rgba(0, 128, 0, 0.8);
}

</style>

</head>

<body>

<div class="login-box">

    <div class="form-box">

        <h2>Welcome To Planet</h2>

        <form action="login" method="post">

            <input type="email" name="email" placeholder="Email Address" required>
            <input type="password" name="password" placeholder="Password" required>

            <button type="submit">Login</button>

        </form>

        <!-- FIXED: moved OUTSIDE form -->
        <a href="register.jsp">Create New Account</a>

    </div>

</div>

</body>
</html>