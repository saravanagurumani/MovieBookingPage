package com.BookingPage.controller;
import com.BookingPage.model.Movies;

import com.BookingPage.service.DaoClass;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/movies")
public class MovieServlet extends HttpServlet {

    DaoClass dao = new DaoClass();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String categories=req.getParameter("categories");
        List<Movies> movies = null;

        if (categories == null || categories.equalsIgnoreCase("all")) {
            categories = "all";
        }
        try {
            movies = dao.getAllMovies(categories);
        } catch (SQLException e) {
            throw new RuntimeException(e);
        } catch (ClassNotFoundException e) {
            throw new RuntimeException(e);
        }
        req.setAttribute("movies", movies);
        req.getRequestDispatcher("movies.jsp").forward(req, resp);
    }
}

