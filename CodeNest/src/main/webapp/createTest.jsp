<%--
  Created by IntelliJ IDEA.
  User: shivamgoyal
  Date: 19/02/26
  Time: 12:00 am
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
  <title>CodeNest - Create Test</title>

  <style>
    body {
      background: linear-gradient(to right, #141e30, #243b55);
      min-height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      font-family: 'Poppins', sans-serif;
      color: white;
    }

    .card {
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
    }

    .input-group {
      margin-bottom: 20px;
    }

    label {
      display: block;
      margin-bottom: 6px;
      font-size: 14px;
    }

    input, textarea {
      width: 100%;
      padding: 10px;
      border-radius: 8px;
      border: none;
      background: rgba(255,255,255,0.15);
      color: white;
    }

    input:focus, textarea:focus {
      background: rgba(255,255,255,0.25);
      outline: none;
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
    }

    .back {
      text-align: center;
      margin-top: 15px;
    }

    .back a {
      color: #00c6ff;
      text-decoration: none;
    }
  </style>
</head>

<body>

<div class="card">
  <h2>Create New Test</h2>

  <form action="createTest" method="post">

    <div class="input-group">
      <label>Test Title</label>
      <input type="text" name="title" required>
    </div>

    <div class="input-group">
      <label>Description</label>
      <textarea name="description" rows="4" required></textarea>
    </div>

    <div class="input-group">
      <label>Start Time</label>
      <input type="datetime-local" name="startTime" required>
    </div>

    <div class="input-group">
      <label>End Time</label>
      <input type="datetime-local" name="endTime" required>
    </div>

    <button type="submit" class="btn">Create Test</button>
  </form>

  <div class="back">
    <a href="adminDashboard.jsp">← Back to Dashboard</a>
  </div>
</div>

</body>
</html>
