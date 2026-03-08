package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import util.DBConnection;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/createTest")
public class CreateTestServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String startTime = request.getParameter("startTime");
        String endTime = request.getParameter("endTime");

        try {
            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO tests (title, description, start_time, end_time) VALUES (?, ?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, title);
            ps.setString(2, description);
            ps.setString(3, startTime);
            ps.setString(4, endTime);

            ps.executeUpdate();

            response.sendRedirect("adminDashboard.jsp");

        } catch(Exception e) {
            e.printStackTrace();
        }
    }
}
