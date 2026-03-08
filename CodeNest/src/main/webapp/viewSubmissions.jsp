<%@ page import="java.util.Map" %>
<%@ page import="java.util.List" %><%--
  Created by IntelliJ IDEA.
  User: shivamgoyal
  Date: 18/02/26
  Time: 10:55 pm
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
    <title>CodeNest - Submissions</title>
    <style>
        body {
            background: #141e30;
            color: white;
            font-family: 'Poppins', sans-serif;
            padding: 40px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: rgba(255,255,255,0.05);
        }

        th, td {
            padding: 12px;
            border-bottom: 1px solid rgba(255,255,255,0.1);
        }

        th {
            background: rgba(255,255,255,0.1);
        }

        tr:hover {
            background: rgba(255,255,255,0.08);
        }

        .code-box {
            background: black;
            padding: 10px;
            border-radius: 6px;
            font-family: monospace;
            max-height: 150px;
            overflow-y: auto;
        }

        a {
            color: #00c6ff;
        }

    </style>
</head>
<body>

<h2>All Submissions</h2>

<table>
    <tr>
        <th>Student</th>
        <th>Problem</th>
        <th>Submitted At</th>
        <th>Code</th>
    </tr>

    <%
        List<Map<String, String>> submissions =
                (List<Map<String, String>>) request.getAttribute("submissions");

        if(submissions != null) {
            for(Map<String, String> sub : submissions) {
    %>
    <tr>
        <td><%= sub.get("name") %></td>
        <td><%= sub.get("title") %></td>
        <td><%= sub.get("time") %></td>
        <td>
            <div class="code-box">
                <pre><%= sub.get("code") %></pre>
            </div>
        </td>
    </tr>
    <%
            }
        }
    %>

</table>

<br>
<a href="adminDashboard.jsp">← Back to Dashboard</a>

</body>
</html>
