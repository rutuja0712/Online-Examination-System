
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Registration</title>

<style>
body {
    font-family: Arial;
    background: #eef2f7;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

.container {
    background: white;
    padding: 30px;
    width: 350px;
    border-radius: 12px;
    box-shadow: 0 4px 15px #ccc;
}

h2 {
    text-align: center;
    color: #263b80;
}

input {
    width: 100%;
    padding: 11px;
    margin: 10px 0;
    box-sizing: border-box;
    border: 1px solid #ccc;
    border-radius: 6px;
}

button {
    width: 100%;
    padding: 12px;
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

<h2>Student Registration</h2>

<%
String message = (String) request.getAttribute("message");
if (message != null) {
%>
    <p style="color:green; text-align:center;">
        <%= message %>
    </p>
<%
}
%>

<form action="RegisterServlet" method="post">

    <input type="text" name="name"
        placeholder="Enter Full Name" required>

    <input type="email" name="email"
        placeholder="Enter Email" required>

    <input type="password" name="password"
        placeholder="Enter Password" required>

    <button type="submit">Register</button>

</form>

<p style="text-align:center;">
Already registered? <a href="login.jsp">Login</a>
</p>

</div>

</body>
</html>
