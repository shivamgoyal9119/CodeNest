package controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import util.DBConnection;

import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/submitProblem")
public class SubmitProblemServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int problemId = Integer.parseInt(request.getParameter("problemId"));
        int testId = Integer.parseInt(request.getParameter("testId"));

        Map<String, String> problem = new HashMap<>();

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM problems WHERE id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, problemId);

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {
                problem.put("id", rs.getString("id"));
                problem.put("title", rs.getString("title"));
                problem.put("description", rs.getString("description"));
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("problem", problem);
        request.setAttribute("testId", testId);

        request.getRequestDispatcher("submitProblem.jsp")
                .forward(request, response);
    }
}
