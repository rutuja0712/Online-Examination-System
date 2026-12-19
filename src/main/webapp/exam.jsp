
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="com.exam.util.DBConnection" %>

<%
if (session.getAttribute("studentId") == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Online Examination</title>

<style>
body {
    font-family: Arial;
    background: #eef2f7;
    padding: 30px;
}

.container {
    background: white;
    padding: 30px;
    max-width: 800px;
    margin: auto;
    border-radius: 12px;
    box-shadow: 0 4px 15px #ccc;
}

h2 {
    text-align: center;
    color: #263b80;
}

.question {
    padding: 20px;
    margin: 20px 0;
    background: #f5f7fc;
    border-radius: 8px;
}

.question p {
    font-weight: bold;
}

label {
    display: block;
    padding: 8px;
    cursor: pointer;
}

button {
    width: 100%;
    padding: 14px;
    background: #263b80;
    color: white;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    font-size: 16px;
}
</style>
</head>

<body>

<div class="container">

<h2>Online Examination</h2>

<p>Student: <%= session.getAttribute("studentName") %></p>

<form action="SubmitExamServlet" method="post">

<%
int count = 0;

String sql = "SELECT * FROM questions ORDER BY question_id";

try (Connection con = DBConnection.getConnection();
     PreparedStatement ps = con.prepareStatement(sql);
     ResultSet rs = ps.executeQuery()) {

    while (rs.next()) {

        count++;
        int id = rs.getInt("question_id");
%>

<div class="question">

<p>Q<%= count %>. <%= rs.getString("question_text") %></p>

<input type="hidden" name="questionId"
       value="<%= id %>">

<label>
<input type="radio" name="answer_<%= id %>" value="A">
<%= rs.getString("option_a") %>
</label>

<label>
<input type="radio" name="answer_<%= id %>" value="B">
<%= rs.getString("option_b") %>
</label>

<label>
<input type="radio" name="answer_<%= id %>" value="C">
<%= rs.getString("option_c") %>
</label>

<label>
<input type="radio" name="answer_<%= id %>" value="D">
<%= rs.getString("option_d") %>
</label>

</div>

<%
    }

} catch (Exception e) {
    e.printStackTrace();
}
%>

<%
if (count == 0) {
%>
    <p style="color:red;text-align:center;">
        No examination questions available!
    </p>
<%
} else {
%>
    <button type="submit">Submit Examination</button>
<%
}
%>

</form>

</div>

</body>
</html>