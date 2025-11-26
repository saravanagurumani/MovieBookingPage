<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Create Account</title>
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
              background-image: url('image/baground2.jpg');
              background-size: cover;
              background-position: center;
              filter: blur(1.8px);
              z-index: -1;
        }
        .register-container {
            background: rgba(0, 0, 0, 0.85);
            padding: 40px;
            border-radius: 12px;
            width: 380px;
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
            margin: 12px 0;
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
            background: #d4af37;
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
<div class="register-container">
    <h2>Create New Account</h2>
    <form action="register" method="post">
        <input type="text" name="name" placeholder="Enter Full Name" required>
        <input type="text" name="username" placeholder="Enter Username" required>
        <input type="password" name="password" placeholder="Enter Password" required>
        <input type="password" name="confirmpassword" placeholder="Confirm Password" required>
        <input type="submit" value="Create Account">
    </form>
    <p style="margin-top: 15px; color: white;">Already have an account? <a href="index.jsp">Login</a></p>
</div>
</body>
</html>
