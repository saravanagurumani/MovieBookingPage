package com.BookingPage.controller;

import com.BookingPage.service.DaoClass;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/booking")
public class BookingServlet extends HttpServlet {

    DaoClass dao = new DaoClass();
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {


        String movieName = req.getParameter("movie");
        String price = req.getParameter("price");

        try {
            List<String> bookedSeats = dao.getBookedSeats(movieName); // NEW
            req.setAttribute("bookedSeats", bookedSeats);
        } catch (Exception e) {
            e.printStackTrace();
        }

        req.setAttribute("movieName", movieName);
        req.setAttribute("price", price);

        req.getRequestDispatcher("showseats.jsp").forward(req, resp);
    }
}
