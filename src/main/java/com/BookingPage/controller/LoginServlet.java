package com.BookingPage.controller;

import com.BookingPage.model.User;
import com.BookingPage.service.DaoClass;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;


@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    DaoClass dao=new DaoClass();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
            String username=req.getParameter("username");
            String password=req.getParameter("password");

            User user=null;
        try {
             user = dao.checkLogin(username, password);
        } catch (SQLException e) {
            throw new RuntimeException(e);
        } catch (ClassNotFoundException e) {
            throw new RuntimeException(e);
        }

        resp.setContentType("text/html");
        PrintWriter out = resp.getWriter();

        if (user != null) {
            HttpSession session = req.getSession();
            session.setAttribute("username", username);
            session.setMaxInactiveInterval(30 * 60); // 30 minutes

            // Create cookie
            Cookie cookie = new Cookie("username", username);
            cookie.setMaxAge(60 * 60 * 24); // 1 day
            resp.addCookie(cookie);

            out.println("<script>");
            out.println("alert('Login Successful! Welcome " + username + "');");
            out.println("window.location = 'dashborad.jsp';");  // redirect to movie page
            out.println("</script>");
        }
        else {
            out.println("<script>");
            out.println("alert('Invalid username or password. Please create an account.');");
            out.println("window.location = 'newuser.jsp';");
            out.println("</script>");
        }
    }
}

