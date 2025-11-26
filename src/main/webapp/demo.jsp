<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.BookingPage.model.Movies" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>index</title>
</head>
<body>
    <h1>Hello from index.jsp!</h1>
    <%
        List<Movies> movies = (List<Movies>) request.getAttribute("movies");
        if (movies != null) {
            for (Movies m : movies) {
                int available = m.getSeats() - m.getBooked();
    %>

    <div class="movie-card">
        <h3><%= m.getMoviename() %></h3>
        <p>Total Seats: <%= m.getSeats() %></p>
        <p>Booked: <%= m.getBooked() %></p>
        <p>Available: <%= available %></p>

        <a href="book.jsp?name=<%= m.getMoviename() %>">
            <button>Book Now</button>
        </a>
    </div>

    <%
            }
        }
    %>
</body>
</html>