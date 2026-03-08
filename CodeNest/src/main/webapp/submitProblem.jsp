<%--
  Created by IntelliJ IDEA.
  User: shivamgoyal
  Date: 19/02/26
  Time: 12:26 am
  To change this template use File | Settings | File Templates.
--%>
<%@ page import="java.util.Map" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    if(session.getAttribute("userId") == null){
        response.sendRedirect("login.jsp");
    }

    Map<String, String> problem =
            (Map<String, String>) request.getAttribute("problem");

    int testId = (int) request.getAttribute("testId");

    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);
%>

<!DOCTYPE html>
<html>
<head>
    <title>CodeNest - Submit Solution</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            background: linear-gradient(to right, #0f2027, #203a43, #2c5364);
            min-height: 100vh;
            color: white;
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
        }

        .back-btn {
            padding: 8px 14px;
            border: none;
            border-radius: 6px;
            background: linear-gradient(to right, #0072ff, #00c6ff);
            color: white;
            cursor: pointer;
        }

        .container {
            max-width: 1000px;
            margin: 40px auto;
            padding: 0 40px;
        }

        .problem-card {
            background: rgba(255,255,255,0.08);
            padding: 25px;
            border-radius: 16px;
            margin-bottom: 25px;
            backdrop-filter: blur(12px);
        }

        .problem-title {
            font-size: 22px;
            font-weight: 600;
            margin-bottom: 10px;
        }

        .problem-desc {
            font-size: 15px;
            opacity: 0.9;
        }

        .editor-card {
            background: rgba(0,0,0,0.8);
            padding: 20px;
            border-radius: 16px;
        }

        textarea {
            width: 100%;
            height: 300px;
            background: #111;
            color: #00ff99;
            border: none;
            outline: none;
            padding: 15px;
            border-radius: 10px;
            font-family: "Courier New", monospace;
            font-size: 14px;
            resize: vertical;
        }

        textarea::placeholder {
            color: #666;
        }

        .submit-btn {
            margin-top: 15px;
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            background: linear-gradient(to right, #00c6ff, #0072ff);
            color: white;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s ease;
        }

        .submit-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 4px 12px rgba(0,0,0,0.5);
        }

    </style>
</head>
<body>

<div class="navbar">
    <div class="brand">CodeNest</div>

    <a href="viewProblems?testId=<%= testId %>">
        <button class="back-btn">← Back to Problems</button>
    </a>
</div>

<div class="container">

    <div class="problem-card">
        <div class="problem-title">
            <%= problem.get("title") %>
        </div>
        <div class="problem-desc">
            <%= problem.get("description") %>
        </div>
    </div>

    <div class="editor-card">

        <form action="submitSolution" method="post">

            <input type="hidden" name="problemId" value="<%= problem.get("id") %>">
            <input type="hidden" name="testId" value="<%= testId %>">

            <textarea name="code" placeholder="// Write your solution here..." required></textarea>

            <br>
            <button type="submit" class="submit-btn">Submit Solution 🚀</button>

        </form>

    </div>

</div>

</body>
</html>
