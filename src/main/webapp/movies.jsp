<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.BookingPage.model.Movies" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>index</title>
</head>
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

   /* ---------- CATEGORY BAR ---------- */
       .categories {
           display: flex;
           gap: 15px;
           margin: 25px auto;
           width: 90%;
           justify-content: center;
       }

       .cat-btn {
           padding: 6px 10px;
           background: white;
           border: 2px solid #e63946;
           color: #372929;
           border-radius: 30px;
           cursor: pointer;
           font-weight: bold;
           font-size: 15px;
           transition: 0.3s;
       }
       .cat-btn:hover {
           background: var(--primary);
           color: white;
       }

       /* ---------- MOVIE GRID ---------- */
       <style>
           .movie-card {
               width: 260px;
               background: #101015;
               border-radius: 14px;
               overflow: hidden;
               margin: 15px;
               color: #fff;
               box-shadow: 0 4px 12px rgba(0,0,0,0.4);
               transition: 0.3s ease;
               cursor: pointer;
           }

           .movie-card:hover {
               transform: translateY(-8px);
               box-shadow: 0 8px 20px rgba(0,0,0,0.6);
           }

           .movie-card img {
               width: 100%;
               height: 320px;
               object-fit: cover;
               border-bottom: 2px solid #222;
           }

           .movie-body {
               padding: 15px;
           }

           .movie-title {
               font-size: 20px;
               font-weight: bold;
               margin-bottom: 10px;
               color: #372929;
           }

           .movie-info {
               display: flex;
               gap: 8px;
               margin-bottom: 10px;
           }

           .badge {
               background: #1f1f27;
               padding: 3px 8px;
               border-radius: 8px;
               font-size: 12px;
           }

           .cert {
               background: #2d4f74;
           }

           .time {
               background: #4f334d;
           }

           .imdb {
               display: inline-block;
               background: #f5c518;
               color: #000;
               font-weight: bold;
               padding: 4px 10px;
               border-radius: 6px;
               font-size: 13px;
               margin-bottom: 10px;
               display: block;
           }

           .seats {
               font-size: 14px;
               margin-bottom: 12px;
               color: #e63946;;
           }

           .buttons {
               display: flex;
               gap: 10px;
           }

           .btn {
               flex: 1;
               padding: 8px;
               border: none;
               border-radius: 8px;
               cursor: pointer;
               font-size: 14px;
               font-weight: bold;
               transition: 0.2s ease;
           }

           .trailer {
               background: #27273a;
               color: #fff;
           }

           .trailer:hover {
               background: #3c3c58;
           }

           .book {
               background: #ff3d47;
               color: #fff;
           }

           .book:hover {
               background: #ff5b63;
           }

           .movies-container {
               display: flex;
               flex-wrap: wrap;
               gap : 30px;
               justify-content: center;
           }
   </style>
<body>
    <!-- NAVBAR -->
    <div class="navbar">
        <div class="navbar-left">SGM / TicketNew</div>

        <div>
            <a href="dashborad.jsp">Home</a>
            <a href="movies.jsp">Movies</a>
            <a href="#">Theatres</a>
            <a href="#">Orders</a>
            <input type="text" class="search-box" placeholder="Search Movies...">
        </div>
    </div>
    <!-- CATEGORY BUTTONS -->
    <div class="categories">
        <a href="movies?category=all"><button class="cat-btn">All</button></a>
        <a href="movies?category=Action"><button class="cat-btn">Action</button></a>
        <a href="movies?category=Comedy"><button class="cat-btn">Comedy</button></a>
        <a href="movies?category=Drama"><button class="cat-btn">Drama</button></a>
        <a href="movies?category=Family"><button class="cat-btn">Family</button></a>
        <a href="movies?category=Romance"><button class="cat-btn">Romance</button></a>
        <a href="movies?category=Thriller"><button class="cat-btn">Thriller</button></a>
    </div>

    <!-- MOVIES GRID -->
    <div class="movies-container">

    <%
    List<Movies> movieList = (List<Movies>) request.getAttribute("movies");
    if (movieList != null) {
        for (Movies m : movieList) {
    %>

        <div class="movie-card">

            <img src="<%= m.getImage_url() %>" alt="<%= m.getMoviename() %>">

            <div class="movie-body">

                <div class="movie-title"><%= m.getMoviename() %></div>

                <div class="movie-info">
                    <span class="badge"><%= m.getCategory() %></span>
                    <span class="badge cert">U/A</span>
                    <span class="badge time">2h 31m</span>
                </div>

                <span class="imdb">IMDB <%= m.getRating() %></span>

                <div class="seats">Seats Left: <%= m.getSeats() %></div>

                <div class="buttons">
                    <button class="btn trailer" onclick="window.open('<%= m.getTrailer_url() %>')">Trailer</button>

                    <button class="btn book"
                     onclick="window.location='booking?movie=<%= m.getMoviename() %>&price=<%= m.getPrice() %>'">
                        Book
                    </button>
                </div>

            </div>
        </div>

    <%
        }
    }
    %>

    </div>
</body>
</html>