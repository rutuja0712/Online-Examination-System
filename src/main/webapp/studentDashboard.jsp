
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
if (session.getAttribute("studentId") == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Student Dashboard</title>
<style>
body {
    font-family: Arial;
    background: #eef2f7;
    text-align: center;
    padding-top: 100px;
}
.container {
    background: white;
    padding: 40px;
    width: 350px;
    margin: auto;
    border-radius: 12px;
}
button {
    padding: 12px 25px;
    background: #263b80;
    color: white;
    border: none;
    border-radius: 6px;
}
</style>
</head>

<body>
<div class="container">

<h2>Welcome, <%= session.getAttribute("studentName") %>!</h2>

<p>You have successfully logged in.</p>
<br><br>

<button onclick="location.href='exam.jsp'">
    Start Examination
</button><br>
<br>
<a href="myResults.jsp">My Results</a><br>
<br>

<button onclick="location.href='LogoutServlet'">
Logout
</button>

</div>
</body>
</html>
