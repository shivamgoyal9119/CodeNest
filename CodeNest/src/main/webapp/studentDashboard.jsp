<%@ page import="java.util.Map" %>
<%@ page import="java.util.List" %><%--
  Created by IntelliJ IDEA.
  User: shivamgoyal
  Date: 18/02/26
  Time: 10:27 pm
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    if(session.getAttribute("userId") == null){
        response.sendRedirect("login.jsp");
    }

    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);
%>

<!DOCTYPE html>
<html>
<head>
    <title>CodeNest - Student Dashboard</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            background: linear-gradient(to right, #1f4037, #99f2c8);
            min-height: 100vh;
            color: #fff;
        }

        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 50px;
            background: rgba(0,0,0,0.6);
            backdrop-filter: blur(10px);
        }

        .brand {
            font-size: 22px;
            font-weight: bold;
            letter-spacing: 1px;
        }

        .logout-btn {
            padding: 8px 16px;
            border: none;
            border-radius: 6px;
            background: linear-gradient(to right, #ff416c, #ff4b2b);
            color: white;
            cursor: pointer;
            font-weight: bold;
        }

        .container {
            padding: 40px 60px;
        }

        .welcome {
            font-size: 26px;
            margin-bottom: 30px;
        }

        .tests-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 25px;
        }

        .card {
            background: rgba(255,255,255,0.1);
            padding: 25px;
            border-radius: 14px;
            backdrop-filter: blur(10px);
            transition: 0.3s ease;
        }

        .card:hover {
            transform: translateY(-6px);
            background: rgba(255,255,255,0.2);
        }

        .card-title {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 10px;
        }

        .card-desc {
            font-size: 14px;
            opacity: 0.9;
            margin-bottom: 15px;
        }

        .start-btn {
            padding: 8px 14px;
            border: none;
            border-radius: 6px;
            background: linear-gradient(to right, #0072ff, #00c6ff);
            color: white;
            cursor: pointer;
            font-weight: bold;
            transition: 0.3s;
        }

        .start-btn:hover {
            box-shadow: 0 4px 12px rgba(0,0,0,0.4);
        }

        .empty-msg {
            opacity: 0.8;
            font-size: 15px;
        }

    </style>
</head>
<body>

<div class="navbar">
    <div class="brand">CodeNest</div>

    <form action="logout" method="get">
        <button class="logout-btn">Logout</button>
    </form>
</div>

<div class="container">

    <div class="welcome">
        Welcome, <%= session.getAttribute("name")%> 👋
    </div>

    <h3 style="margin-bottom: 20px;">Available Tests</h3>

    <div class="tests-grid">

        <%
            List<Map<String, String>> tests =
                    (List<Map<String, String>>) request.getAttribute("tests");

            if(tests != null && !tests.isEmpty()) {
                for(Map<String, String> test : tests) {
        %>
        <div class="card">
            <div class="card-title">
                <%= test.get("title") %>
            </div>

            <div class="card-desc">
                <%= test.get("description") %>
            </div>

            <a href="viewProblems?testId=<%= test.get("id") %>">
                <button class="start-btn">Start Test</button>
            </a>
        </div>
        <%
            }
        } else {
        %>
        <div class="empty-msg">
            No tests available right now.
        </div>
        <%
            }
        %>

    </div>

</div>

</body>
</html>
