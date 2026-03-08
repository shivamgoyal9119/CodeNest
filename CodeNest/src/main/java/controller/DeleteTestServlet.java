package controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import util.DBConnection;

import java.io.IOException;
import java.sql.*;

@WebServlet("/deleteTest")
public class DeleteTestServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int testId = Integer.parseInt(request.getParameter("testId"));

        try {
            Connection con = DBConnection.getConnection();

            String sql = "DELETE FROM tests WHERE id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, testId);
            ps.executeUpdate();

        } catch(Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("adminDashboard.jsp");
    }
}
