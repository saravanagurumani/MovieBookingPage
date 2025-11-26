package com.BookingPage.controller;

import com.BookingPage.service.DaoClass;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/ConfirmBooking")
public class ConfirmBookingServlet extends HttpServlet {

    DaoClass dao = new DaoClass();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String movieName = req.getParameter("movieName");
        String seats = req.getParameter("selectedSeats");
        String total = req.getParameter("total");
        String seatCount = req.getParameter("seatCount");

        String[] seatArray = seats.split(",");

        // Save seats in DB
        try {
            dao.saveBookedSeats(movieName, seatArray);
        } catch (Exception e) {
            e.printStackTrace();
        }

        String bookingRef = "TKT" + System.currentTimeMillis();

        req.setAttribute("movieName", movieName);
        req.setAttribute("seats", seats);
        req.setAttribute("total", total);
        req.setAttribute("seatCount", seatCount);
        req.setAttribute("bookingRef", bookingRef);

        req.getRequestDispatcher("ticket.jsp").forward(req, resp);
    }
}
