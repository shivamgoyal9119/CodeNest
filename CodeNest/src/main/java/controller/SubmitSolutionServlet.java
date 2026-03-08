package controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import util.DBConnection;

import java.io.IOException;
import java.sql.*;

@WebServlet("/submitSolution")
public class SubmitSolutionServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int problemId = Integer.parseInt(request.getParameter("problemId"));
        int testId = Integer.parseInt(request.getParameter("testId"));
        String code = request.getParameter("code");

        int userId = (int) request.getSession().getAttribute("userId");

        try {
            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO submissions (user_id, problem_id, code) VALUES (?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.setInt(2, problemId);
            ps.setString(3, code);

            ps.executeUpdate();

        } catch(Exception e) {
            e.printStackTrace();
        }

        // -> Redirect back to same test problems page
        response.sendRedirect("viewProblems?testId=" + testId);
    }
}
