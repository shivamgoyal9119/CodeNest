<%--
  Created by IntelliJ IDEA.
  User: shivamgoyal
  Date: 18/02/26
  Time: 10:48 pm
  To change this template use File | Settings | File Templates.
--%>
<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    if(session.getAttribute("role") == null ||
            !session.getAttribute("role").equals("admin")) {
        response.sendRedirect("login.jsp");
    }

    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);
%>

<!DOCTYPE html>
<html>
<head>
    <title>CodeNest - Admin Dashboard</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            background: linear-gradient(to right, #141e30, #243b55);
            min-height: 100vh;
            color: white;
        }

        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 50px;
            background: rgba(0,0,0,0.6);
        }

        .brand {
            font-size: 22px;
            font-weight: bold;
        }

        .logout-btn {
            padding: 8px 16px;
            border: none;
            border-radius: 6px;
            background: linear-gradient(to right, #ff416c, #ff4b2b);
            color: white;
            cursor: pointer;
        }

        .container {
            padding: 40px 60px;
        }

        .welcome {
            font-size: 26px;
            margin-bottom: 40px;
        }

        .cards {
            display: flex;
            gap: 30px;
            flex-wrap: wrap;
            margin-bottom: 60px;
        }

        .card {
            background: rgba(255,255,255,0.08);
            padding: 30px;
            border-radius: 14px;
            width: 250px;
            transition: 0.3s ease;
            backdrop-filter: blur(10px);
        }

        .card:hover {
            transform: translateY(-8px);
            background: rgba(255,255,255,0.18);
        }

        .card h3 {
            margin-bottom: 15px;
        }

        .card-btn {
            margin-top: 15px;
            padding: 8px 14px;
            border: none;
            border-radius: 6px;
            background: linear-gradient(to right, #0072ff, #00c6ff);
            color: white;
            cursor: pointer;
        }

        .test-card {
            background: rgba(255,255,255,0.08);
            padding: 20px;
            border-radius: 12px;
            margin-bottom: 15px;
            backdrop-filter: blur(10px);
        }

        .delete-btn {
            margin-top: 10px;
            padding: 6px 12px;
            background: red;
            border: none;
            border-radius: 6px;
            color: white;
            cursor: pointer;
        }

        h2 {
            margin-bottom: 20px;
        }
    </style>
</head>

<body>

<div class="navbar">
    <div class="brand">CodeNest - Admin</div>
    <form action="logout" method="get">
        <button class="logout-btn">Logout</button>
    </form>
</div>

<div class="container">

    <div class="welcome">
        Welcome Admin, <%= session.getAttribute("name")%> 👑
    </div>

    <!-- Feature Cards -->
    <div class="cards">

        <div class="card">
            <h3>Create Test</h3>
            <p>Create new coding test for students.</p>
            <a href="createTest.jsp">
                <button class="card-btn">Create</button>
            </a>
        </div>

        <div class="card">
            <h3>Add Problem</h3>
            <p>Add problems to existing tests.</p>
            <a href="addProblem.jsp">
                <button class="card-btn">Add</button>
            </a>
        </div>

        <div class="card">
            <h3>View Submissions</h3>
            <p>Check student submitted codes.</p>
            <a href="viewSubmissions">
                <button class="card-btn">View</button>
            </a>
        </div>

    </div>

    <!-- Manage Tests Section -->
    <h2>Manage Tests</h2>

    <%
        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT * FROM tests ORDER BY id DESC";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while(rs.next()) {
    %>

    <div class="test-card">
        <h3><%= rs.getString("title") %> -- #ID <%= rs.getInt("id")%></h3>
        <p><%= rs.getString("description") %></p>

        <a href="deleteTest?testId=<%= rs.getInt("id") %>"
           onclick="return confirm('Are you sure you want to delete this test?');">
            <button class="delete-btn">Delete Test</button>
        </a>
    </div>

    <%
            }
        } catch(Exception e) {
            e.printStackTrace();
        }
    %>

</div>

</body>
</html>
