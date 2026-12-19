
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
<meta charset="UTF-8">
<title>Add Question</title>

<style>
body {
    font-family: Arial;
    background: #eef2f7;
    display: flex;
    justify-content: center;
    padding: 40px;
}

.container {
    background: white;
    padding: 30px;
    width: 450px;
    border-radius: 12px;
    box-shadow: 0 4px 15px #ccc;
}

h2 {
    text-align: center;
    color: #263b80;
}

input, textarea, select {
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

<h2>Add Examination Question</h2>

<% if ("1".equals(request.getParameter("success"))) { %>
    <p style="color:green;">Question Added Successfully!</p>
<% } %>

<% if ("1".equals(request.getParameter("error"))) { %>
    <p style="color:red;">Unable to Add Question!</p>
<% } %>
<form action="AddQuestionServlet" method="post">

    <textarea name="question"
        placeholder="Enter Question" required></textarea>

    <input type="text" name="optionA"
        placeholder="Option A" required>

    <input type="text" name="optionB"
        placeholder="Option B" required>

    <input type="text" name="optionC"
        placeholder="Option C" required>

    <input type="text" name="optionD"
        placeholder="Option D" required>

    <label>Select Correct Answer:</label>

    <select name="correctOption" required>
        <option value="">Select Correct Option</option>
        <option value="A">Option A</option>
        <option value="B">Option B</option>
        <option value="C">Option C</option>
        <option value="D">Option D</option>
    </select>

    <button type="submit">Add Question</button>

</form>

</div>

</body>
</html>
