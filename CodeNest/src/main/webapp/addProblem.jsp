<%--
  Created by IntelliJ IDEA.
  User: shivamgoyal
  Date: 18/02/26
  Time: 11:46 pm
  To change this template use File | Settings | File Templates.
--%>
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
    <title>CodeNest - Add Problem</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            min-height: 100vh;
            background: linear-gradient(to right, #141e30, #243b55);
            display: flex;
            justify-content: center;
            align-items: center;
            color: white;
        }

        .container {
            width: 500px;
            padding: 40px;
            border-radius: 16px;
            background: rgba(255,255,255,0.08);
            backdrop-filter: blur(15px);
            box-shadow: 0 8px 32px rgba(0,0,0,0.4);
        }

        h2 {
            text-align: center;
            margin-bottom: 30px;
            letter-spacing: 1px;
        }

        .input-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-size: 14px;
            opacity: 0.8;
        }

        input, textarea {
            width: 100%;
            padding: 10px;
            border-radius: 8px;
            border: none;
            outline: none;
            background: rgba(255,255,255,0.15);
            color: white;
            font-size: 14px;
        }

        textarea {
            resize: none;
        }

        input:focus, textarea:focus {
            background: rgba(255,255,255,0.25);
        }

        .btn {
            width: 100%;
            padding: 12px;
            border-radius: 8px;
            border: none;
            background: linear-gradient(to right, #0072ff, #00c6ff);
            color: white;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.5);
        }

        .back-link {
            text-align: center;
            margin-top: 15px;
        }

        .back-link a {
            color: #00c6ff;
            text-decoration: none;
        }

        .back-link a:hover {
            text-decoration: underline;
        }

    </style>

</head>
<body>

<div class="container">

    <h2>Add New Problem</h2>

    <form action="addProblem" method="post">

        <div class="input-group">
            <label>Test ID</label>
            <input type="number" name="testId" required>
        </div>

        <div class="input-group">
            <label>Problem Title</label>
            <input type="text" name="title" required>
        </div>

        <div class="input-group">
            <label>Problem Description</label>
            <textarea name="description" rows="5" required></textarea>
        </div>

        <button type="submit" class="btn">Add Problem</button>

    </form>

    <div class="back-link">
        <a href="adminDashboard.jsp">← Back to Dashboard</a>
    </div>

</div>

</body>
</html>

