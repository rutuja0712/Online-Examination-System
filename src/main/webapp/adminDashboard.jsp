
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
if (session.getAttribute("adminId") == null) {
    response.sendRedirect("adminLogin.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Admin Dashboard</title>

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
    width: 400px;
    margin: auto;
    border-radius: 12px;
}

button {
    padding: 12px 25px;
    background: #263b80;
    color: white;
    border: none;
    border-radius: 6px;
    cursor: pointer;
}
</style>
</head>

<body>

<div class="container">

<h2>Welcome Admin!</h2>

<p>You have successfully logged in.</p>

<br>
<button onclick="location.href='addQuestion.jsp'">
    Add Questions
</button>

<br><br>

<button onclick="location.href='viewQuestions.jsp'">
    View All Questions
</button><br>
<br>
<a href="adminResults.jsp">View Student Results</a>
<a href="LogoutServlet">Logout</a>

<h3>Online Examination System</h3>

</div>

</body>
</html>
