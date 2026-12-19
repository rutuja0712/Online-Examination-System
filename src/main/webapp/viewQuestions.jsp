
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="com.exam.util.DBConnection" %>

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
<title>View Questions</title>

<style>
body {
    font-family: Arial;
    background: #eef2f7;
    padding: 30px;
}

.container {
    background: white;
    padding: 25px;
    border-radius: 12px;
    max-width: 1100px;
    margin: auto;
}

h2 {
    text-align: center;
    color: #263b80;
}

table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
}

th, td {
    padding: 12px;
    border: 1px solid #ddd;
    text-align: center;
}

th {
    background: #263b80;
    color: white;
}

a {
    color: #263b80;
    text-decoration: none;
    font-weight: bold;
}

button {
    padding: 8px 12px;
    background: #263b80;
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
}

.delete-btn {
    background: #dc3545;
}

.back-btn {
    display: inline-block;
    margin-top: 20px;
    padding: 10px 15px;
    background: #263b80;
    color: white;
    border-radius: 5px;
}

.message {
    text-align: center;
    font-weight: bold;
}
</style>
</head>

<body>

<div class="container">

<h2>All Examination Questions</h2>

<%
if ("1".equals(request.getParameter("deleted"))) {
%>
    <p class="message" style="color:green;">
        Question Deleted Successfully!
    </p>
<%
}

if ("1".equals(request.getParameter("error"))) {
%>
    <p class="message" style="color:red;">
        Unable to Delete Question!
    </p>
<%
}
%>

<table>

<tr>
    <th>ID</th>
    <th>Question</th>
    <th>Option A</th>
    <th>Option B</th>
    <th>Option C</th>
    <th>Option D</th>
    <th>Correct Answer</th>
    <th>Action</th>
</tr>

<%
String sql = "SELECT * FROM questions";

try (Connection con = DBConnection.getConnection();
     PreparedStatement ps = con.prepareStatement(sql);
     ResultSet rs = ps.executeQuery()) {

    while (rs.next()) {
%>

<tr>

    <td><%= rs.getInt("question_id") %></td>

    <td><%= rs.getString("question_text") %></td>

    <td><%= rs.getString("option_a") %></td>

    <td><%= rs.getString("option_b") %></td>

    <td><%= rs.getString("option_c") %></td>

    <td><%= rs.getString("option_d") %></td>

    <td><%= rs.getString("correct_option") %></td>

    <td>

        <a href="editQuestion.jsp?id=<%= rs.getInt("question_id") %>">
            Edit
        </a>

        <br><br>

        <form action="DeleteQuestionServlet" method="post"
              style="display:inline;"
              onsubmit="return confirm('Are you sure you want to delete this question?');">

            <input type="hidden" name="id"
                   value="<%= rs.getInt("question_id") %>">

            <button type="submit" class="delete-btn">
                Delete
            </button>

        </form>

    </td>

</tr>

<%
    }

} catch (Exception e) {
    e.printStackTrace();
%>

<tr>
    <td colspan="8" style="color:red;">
        Error loading questions. Please check database connection.
    </td>
</tr>

<%
}
%>

</table>

<a href="adminDashboard.jsp" class="back-btn">
    Back to Dashboard
</a>

</div>

</body>
</html>
