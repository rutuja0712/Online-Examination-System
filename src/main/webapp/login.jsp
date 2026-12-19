
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Login</title>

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

<h2>Student Login</h2>

<form action="LoginServlet" method="post">

    <input type="email" name="email"
        placeholder="Enter Email" required>

    <input type="password" name="password"
        placeholder="Enter Password" required>

    <button type="submit">Login</button>

</form>

<p style="text-align:center;">
New Student? <a href="register.jsp">Register Here</a>
</p>

</div>

</body>
</html>
