package com.BookingPage.service;

import com.BookingPage.Repository.DbConnection;
import com.BookingPage.model.Movies;
import com.BookingPage.model.User;

import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class DaoClass {

    public boolean adduser(User user) throws SQLException, ClassNotFoundException {
        Connection con = DbConnection.getconnection();
        String sql = "INSERT INTO users(name, username, password) VALUES (?, ?, ?)";
        PreparedStatement pdst=con.prepareStatement(sql);
        pdst.setString(1,user.getName());
        pdst.setString(2,user.getUsername());
        pdst.setString(3,user.getPassword());
        int result=pdst.executeUpdate();

        return result>0;
    }

    public User checkLogin(String username, String password) throws SQLException, ClassNotFoundException {
        Connection con = DbConnection.getconnection();
        String sql = "SELECT * FROM users WHERE username = ? AND password = ?";

        try {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return new User(
                        rs.getString("name"),
                        rs.getString("username"),
                        rs.getString("password")
                );
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }


    public List<Movies> getAllMovies(String category) throws SQLException, ClassNotFoundException {
        List<Movies> list = new ArrayList<>();
        Connection con = DbConnection.getconnection();

        String query;

        if (category.equalsIgnoreCase("all")) {
            query = "SELECT * FROM movies";
        } else {
            query = "SELECT * FROM movies WHERE category = ?";
        }


        try {
            PreparedStatement ps = con.prepareStatement(query);

            if (!category.equalsIgnoreCase("all")) {
                ps.setString(1, category);
            }

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Movies m = new Movies(
                        rs.getString("moviename"),
                        rs.getInt("price"),
                        rs.getString("category"),
                        rs.getInt("rating"),
                        rs.getInt("seats"),
                        rs.getString("image_url"),
                        rs.getString("trailer_url")
                );
                list.add(m);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }


    public void saveBookedSeats(String movieName, String[] seats)
            throws Exception {

        Connection con = DbConnection.getconnection();
        String sql = "INSERT INTO booked_seats(movie_name, seat_no) VALUES(?, ?)";

        PreparedStatement ps = con.prepareStatement(sql);

        for (String seat : seats) {
            ps.setString(1, movieName);
            ps.setString(2, seat);
            ps.addBatch();
        }

        ps.executeBatch();

        ps.close();
        con.close();
    }

    public List<String> getBookedSeats(String movieName) throws Exception {

        List<String> list = new ArrayList<>();
        Connection con = DbConnection.getconnection();

        String sql = "SELECT seat_no FROM booked_seats WHERE movie_name = ?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setString(1, movieName);

        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            list.add(rs.getString("seat_no"));
        }

        rs.close();
        ps.close();
        con.close();

        return list;
    }

}
