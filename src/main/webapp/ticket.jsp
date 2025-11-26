<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Your Ticket</title>
    <style>
        body { background:#0f0f15; color:white; font-family:Arial; padding:30px; }
        .ticket-box {
            width:700px;
            margin:auto;
            background:#181820;
            padding:25px;
            border-radius:12px;
            box-shadow:0 8px 25px rgba(0,0,0,0.6);
        }
        .ref { background:#0b0b0d; padding:10px; border-radius:6px; display:inline-block; }
        .btn { margin-top:20px; padding:12px 22px; background:#ff3d47; color:white; border:none; border-radius:8px; cursor:pointer; }
    </style>
</head>
<body>

<div class="ticket-box">
    <h2>Your Ticket</h2>
    <div class="ref">Booking ID: <b><%= request.getAttribute("bookingRef") %></b></div>

    <p><b>Movie:</b> <%= request.getAttribute("movieName") %></p>
    <p><b>Seats:</b> <%= request.getAttribute("seats") %></p>
    <p><b>Tickets:</b> <%= request.getAttribute("seatCount") %></p>
    <p><b>Total Paid:</b> ₹<%= request.getAttribute("total") %></p>

    <button class="btn" onclick="window.print()">Print Ticket</button>
</div>

</body>
</html>
