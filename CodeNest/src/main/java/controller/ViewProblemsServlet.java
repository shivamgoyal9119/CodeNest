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

@WebServlet("/viewProblems")
public class ViewProblemsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int testId = Integer.parseInt(request.getParameter("testId"));

        List<Map<String, String>> problems = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM problems WHERE test_id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, testId);

            ResultSet rs = ps.executeQuery();

            while(rs.next()) {
                Map<String, String> row = new HashMap<>();
                row.put("id", rs.getString("id"));
                row.put("title", rs.getString("title"));
                row.put("description", rs.getString("description"));
                problems.add(row);
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("problems", problems);
        request.setAttribute("testId", testId);

        request.getRequestDispatcher("viewProblems.jsp").forward(request, response);
    }
}
