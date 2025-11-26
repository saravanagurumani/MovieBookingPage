<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login Page</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;

            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .bg {
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background-image: url('image/baground.jpg');
                background-size: cover;
                background-position: center;
                filter: blur(1.8px);
                z-index: -1;
            }
        .login-container {
            background: rgba(0, 0, 0, 0.25);
            padding: 40px;
            border-radius: 12px;
            width: 350px;
            box-shadow: 0 0 20px gold;
            text-align: center;
        }
        h2 {
            color: gold;
            margin-bottom: 20px;
        }
        input[type="text"], input[type="password"] {
            width: 90%;
            padding: 12px;
            margin: 10px 0;
            border: 2px solid gold;
            border-radius: 8px;
            background: black;
            color: gold;
            font-size: 14px;
        }
        input[type="submit"] {
            width: 100%;
            padding: 12px;
            background: gold;
            color: black;
            font-weight: bold;
            border: none;
            font-size: 16px;
            border-radius: 8px;
            cursor: pointer;
        }
        input[type="submit"]:hover {
            background: #ffee00;
        }
        a {
            color: gold;
            text-decoration: none;
        }
        a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
     <div class="bg"></div>
<div class="login-container">
    <h2>Movie Booking Login</h2>
    <form action="login" method="post">
        <input type="text" name="username" placeholder="Enter Username" required>
        <input type="password" name="password" placeholder="Enter Password" required>
        <input type="submit" value="Login">
    </form>
    <p style="margin-top: 15px; color: white;">New user? <a href="newuser.jsp">Create Account</a></p>
</div>
</body>
</html>
