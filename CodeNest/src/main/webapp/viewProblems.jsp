<%@ page import="java.util.Map" %>
<%@ page import="java.util.List" %><%--
  Created by IntelliJ IDEA.
  User: shivamgoyal
  Date: 19/02/26
  Time: 12:12 am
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
  <title>CodeNest - Problems</title>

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
      padding: 40px 60px;
    }

    h2 {
      margin-bottom: 30px;
    }

    .problems-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
      gap: 25px;
    }

    .card {
      background: rgba(255,255,255,0.08);
      padding: 25px;
      border-radius: 16px;
      backdrop-filter: blur(12px);
      transition: 0.3s ease;
    }

    .card:hover {
      transform: translateY(-6px);
      background: rgba(255,255,255,0.18);
    }

    .problem-title {
      font-size: 18px;
      font-weight: 600;
      margin-bottom: 10px;
    }

    .problem-desc {
      font-size: 14px;
      opacity: 0.9;
      margin-bottom: 15px;
    }

    .solve-btn {
      padding: 8px 14px;
      border: none;
      border-radius: 6px;
      background: linear-gradient(to right, #00c6ff, #0072ff);
      color: white;
      font-weight: bold;
      cursor: pointer;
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

  <a href="studentTests">
    <button class="back-btn">← Back to Tests</button>
  </a>
</div>

<div class="container">

  <h2>Problems</h2>

  <div class="problems-grid">

    <%
      List<Map<String, String>> problems =
              (List<Map<String, String>>) request.getAttribute("problems");

      if(problems != null && !problems.isEmpty()) {
        for(Map<String, String> p : problems) {
    %>
    <div class="card">
      <div class="problem-title">
        <%= p.get("title") %>
      </div>

      <div class="problem-desc">
        <%= p.get("description") %>
      </div>

      <a href="submitProblem?problemId=<%= p.get("id") %>&testId=<%= request.getAttribute("testId") %>">
        <button class="solve-btn">Solve Problem</button>
      </a>
      </a>
    </div>
    <%
      }
    } else {
    %>
    <div class="empty-msg">
      No problems found for this test.
    </div>
    <%
      }
    %>

  </div>

</div>

</body>
</html>
