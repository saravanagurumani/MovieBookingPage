<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<html>
<head>
    <title>Seat Booking</title>

    <style>
        body {
            background: #0f0f15;
            font-family: Arial;
            color: white;
            text-align: center;
            padding-top: 20px;
        }

        .screen {
            width: 60%;
            margin: auto;
            padding: 15px;
            background: #ffffff25;
            border-radius: 10px;
            margin-bottom: 25px;
            font-size: 20px;
        }

        .seat-container {
            display: inline-block;
            padding: 20px;
            background: #1a1a25;
            border-radius: 12px;
        }

        .row {
            margin: 10px 0;
            display: flex;
            align-items: center;
        }

        .row-label {
            width: 30px;
            font-size: 18px;
            font-weight: bold;
            color: #ffce54;
            margin-right: 10px;
        }

        .seat {
            width: 32px;
            height: 32px;
            background: #2a2a38;
            border-radius: 6px;
            margin: 5px;
            display: flex;
            justify-content: center;
            align-items: center;
            cursor: pointer;
            transition: 0.2s;
            font-size: 14px;
            color: white;
        }

        .seat:hover {
            transform: scale(1.15);
            background: #3c3c55;
        }

        .seat.selected {
            background: #ff3d47;
        }

        .seat.booked {
            background: #666;
            cursor: not-allowed;
        }

        .summary {
            margin-top: 25px;
            font-size: 18px;
        }

        .btn-pay {
            margin-top: 20px;
            background: #ff3d47;
            color: white;
            padding: 12px 30px;
            border-radius: 8px;
            font-size: 18px;
            cursor: pointer;
            border: none;
        }

        .btn-pay:hover {
            background: #ff6168;
        }
    </style>

</head>
<body>

<h1>Seat Booking</h1>
<h2><%= request.getAttribute("movieName") %></h2>

<div class="screen">SCREEN THIS WAY</div>

<div class="seat-container">

<%
    List<String> bookedSeats = (List<String>) request.getAttribute("bookedSeats");
%>
    <%
        char rowLabel = 'A';
        for (int r = 1; r <= 10; r++) {
    %>

        <div class="row">
            <div class="row-label"><%= rowLabel %></div>

            <% for (int s = 1; s <= 12; s++) { %>
                <%
                    String seatNo = rowLabel + String.valueOf(s);
                    boolean isBooked = bookedSeats != null && bookedSeats.contains(seatNo);
                %>

                <div class="seat <%= isBooked ? "booked" : "" %>"
                     data-seat="<%= seatNo %>"
                     onclick="<%= isBooked ? "" : "selectSeat(this)" %>">
                    <%= s %>
                </div>
            <% } %>

        </div>

    <%
        rowLabel++;
        }
    %>

</div>

<div class="summary">
    Selected Seats: <span id="count">0</span><br>
    Total Price: ₹ <span id="total">0</span>
</div>

<form id="bookingForm" method="post">
    <input type="hidden" id="selectedSeatsInput" name="selectedSeats">
    <input type="hidden" id="seatCountInput" name="seatCount">
    <input type="hidden" id="totalInput" name="totalAmount">

    <input type="hidden" name="movie" value="<%= request.getAttribute("movieName") %>">
    <input type="hidden" name="price" value="<%= request.getAttribute("price") %>">
</form>

<button type="button" class="btn-pay" id="proceedBtn" onclick="confirmBooking()">
    Confirm Booking
</button>

<script>
    let ticketPrice = <%= request.getAttribute("price") %>;
    let countElement = document.getElementById("count");
    let totalElement = document.getElementById("total");

    function selectSeat(seat) {
        if (seat.classList.contains("booked")) return;

        seat.classList.toggle("selected");

        let selected = document.querySelectorAll(".seat.selected").length;

        countElement.innerText = selected;
        totalElement.innerText = selected * ticketPrice;
    }

    function confirmBooking() {
        const selectedEls = document.querySelectorAll('.seat.selected');
        if (selectedEls.length === 0) {
            alert('Please select at least one seat.');
            return;
        }

        const seats = Array.from(selectedEls).map(e => e.getAttribute('data-seat'));
        document.getElementById('selectedSeatsInput').value = seats.join(',');
        document.getElementById('seatCountInput').value = seats.length;
        document.getElementById('totalInput').value = seats.length * Number(<%=request.getAttribute("price")%>);

        document.getElementById('bookingForm').action = 'ConfirmBooking';
        document.getElementById('bookingForm').submit();
    }
</script>

</body>
</html>
