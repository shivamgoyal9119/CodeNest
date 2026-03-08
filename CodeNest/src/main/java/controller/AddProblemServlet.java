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

@WebServlet("/addProblem")
public class AddProblemServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int testId = Integer.parseInt(request.getParameter("testId"));
        String title = request.getParameter("title");
        String description = request.getParameter("description");

        try {
            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO problems (test_id, title, description) VALUES (?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, testId);
            ps.setString(2, title);
            ps.setString(3, description);

            ps.executeUpdate();

            response.sendRedirect("adminDashboard.jsp");

        } catch(Exception e) {
            e.printStackTrace();
        }
    }
}
