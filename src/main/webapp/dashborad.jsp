<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>SGM / TicketNew Dashboard</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<style>
    :root {
        --primary: #e63946; /* light red */
        --gray-dark: #333;
        --gray-light: #777;
        --border-light: #e5e5e5;
        --bg-light: #fafafa;
    }

    body {
        margin: 0;
        font-family: Arial, sans-serif;
        background: var(--bg-light);
    }

    /* ---------- NAVBAR ---------- */
    .navbar {
        background: white;
        padding: 20px 35px;
        display: flex;
        align-items: center;
        justify-content: space-between;
        border-bottom: 2px solid gray;
        box-shadow: 0 3px 10px rgba(0,0,0,0.08);
    }
    .navbar-left {
        font-size: 23px;
        font-weight: bold;
        color: var(--primary);
    }
    .navbar a {
        text-decoration: none;
        margin-left: 25px;
        color : #777;
        font-weight: 600;
        font-size: 16px;
        font-family: sans-serif;
    }

    .search-box {
        padding: 10px 15px;
        width: 260px;
        border-radius: 25px;
        border: 2px solid var(--primary);
        outline: none;
        margin-left: 30px;
    }

    /* ---------- SLIDER ---------- */
    .slider {
        position: relative;
        width: 100%;
        height: 360px;
        overflow: hidden;
        border-bottom: 2px solid var(--border-light);
    }

    .slides {
        display: flex;
        width: 300%;
        animation: slide 14s infinite;
    }
    .slides img {
        width: 100%;
        height: 360px;
        object-fit: cover;
    }

    @keyframes slide {
        0% { margin-left: 0%; }
        33% { margin-left: 0%; }
        38% { margin-left: -100%; }
        71% { margin-left: -100%; }
        76% { margin-left: -200%; }
        100% { margin-left: -200%; }
    }

    .hero-content {
        position: absolute;
        bottom: 35px;
        left: 40px;
        color: white;
        text-shadow: 2px 2px 8px black;
    }
    .hero-title {
        font-size: 34px;
        font-weight: bold;
    }
    .hero-btn {
        margin-top: 10px;
        padding: 10px 22px;
        background: var(--primary);
        border: none;
        border-radius: 8px;
        color: white;
        cursor: pointer;
        font-weight: bold;
        font-size: 15px;
    }

 </style>
</head>

<body>

<!-- NAVBAR -->
<div class="navbar">
    <div class="navbar-left">SGM / TicketNew</div>

    <div>
        <a href="#">Home</a>
        <a href="movies.jsp">Movies</a>
        <a href="#">Theatres</a>
        <a href="#">Orders</a>
        <input type="text" class="search-box" placeholder="Search Movies...">
    </div>
</div>

<!-- SLIDER BANNER -->
<div class="slider">
    <div class="slides">
        <img src="https://assets-in.bmscdn.com/discovery-catalog/events/et00430817-tbpwwbkeby-landscape.jpg">
        <img src="data:image/jpeg;base64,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">
        <img src="https://assets-in.bmscdn.com/iedb/movies/images/mobile/listing/medium/parasakthi-et00431398-1756124328.jpg">
    </div>

    <div class="hero-content">
        <div class="hero-title">Now Showing</div>
        <button class="hero-btn">Book Tickets</button>
    </div>
</div>
</body>
</html>
