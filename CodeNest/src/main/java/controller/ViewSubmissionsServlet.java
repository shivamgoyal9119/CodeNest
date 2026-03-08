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
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/viewSubmissions")
public class ViewSubmissionsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Map<String, String>> submissions = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT s.id, u.name, p.title, s.code, s.submitted_at " +
                    "FROM submissions s " +
                    "JOIN users u ON s.user_id = u.id " +
                    "JOIN problems p ON s.problem_id = p.id " +
                    "ORDER BY s.submitted_at DESC";

            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while(rs.next()) {
                Map<String, String> row = new HashMap<>();
                row.put("id", rs.getString("id"));
                row.put("name", rs.getString("name"));
                row.put("title", rs.getString("title"));
                row.put("code", rs.getString("code"));
                row.put("time", rs.getString("submitted_at"));

                submissions.add(row);
            }

            System.out.println("Submissions count: " + submissions.size());

        } catch(Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("submissions", submissions);
        request.getRequestDispatcher("viewSubmissions.jsp").forward(request, response);
    }
}
