package com.BookingPage.controller;

import com.BookingPage.model.User;
import com.BookingPage.service.DaoClass;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;

@WebServlet("/register")
public class NewRegisterServlet extends HttpServlet {

    DaoClass dao=new DaoClass();
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String name=req.getParameter("name");
        String username=req.getParameter("username");
        String password=req.getParameter("password");
        String confirmpassword=req.getParameter("confirmpassword");

        if(password.equals(confirmpassword)) {
            try {
                dao.adduser(new User(name, username, password));

                PrintWriter out = resp.getWriter();
                out.println("<script>");
                out.println("alert('Account created successfully!');");
                out.println("window.location = 'index.jsp';");
                out.println("</script>");

            } catch (Exception e) {
                e.printStackTrace();
            }
        } else {
            PrintWriter out = resp.getWriter();
            out.println("<script>");
            out.println("alert('Password does not match!');");
            out.println("window.location = 'newuser.jsp';");
            out.println("</script>");
        }
    }
}
