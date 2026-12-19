
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="com.exam.util.DBConnection" %>

<%
if (session.getAttribute("studentId") == null) {
    response.sendRedirect("login.jsp");
    return;
}

int studentId = (Integer) session.getAttribute("studentId");

String resultIdParam = request.getParameter("resultId");

if (resultIdParam == null) {
    response.sendRedirect("studentDashboard.jsp");
    return;
}

int resultId = Integer.parseInt(resultIdParam);

int totalQuestions = 0;
int correctAnswers = 0;
int marks = 0;
double percentage = 0;

boolean found = false;

String sql = "SELECT * FROM results WHERE result_id=? AND student_id=?";

try (Connection con = DBConnection.getConnection();
     PreparedStatement ps = con.prepareStatement(sql)) {

    ps.setInt(1, resultId);
    ps.setInt(2, studentId);

    try (ResultSet rs = ps.executeQuery()) {

        if (rs.next()) {
            found = true;
            totalQuestions = rs.getInt("total_questions");
            correctAnswers = rs.getInt("correct_answers");
            marks = rs.getInt("marks");
            percentage = rs.getDouble("percentage");
        }
    }

} catch (Exception e) {
    e.printStackTrace();
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Examination Result</title>

<style>
body {
    font-family: Arial;
    background: #eef2f7;
    text-align: center;
    padding: 50px;
}

.container {
    background: white;
    padding: 35px;
    max-width: 450px;
    margin: auto;
    border-radius: 12px;
    box-shadow: 0 4px 15px #ccc;
}

h2 {
    color: #263b80;
}

.result {
    font-size: 22px;
    color: #16803c;
    font-weight: bold;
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

<% if (found) { %>

<h2>Examination Result</h2>

<p>Student: <%= session.getAttribute("studentName") %></p>

<hr>

<p>Total Questions: <%= totalQuestions %></p>

<p>Correct Answers: <%= correctAnswers %></p>

<p>Incorrect / Unanswered:
<%= totalQuestions - correctAnswers %></p>

<p>Marks Obtained: <%= marks %> / <%= totalQuestions %></p>

<p class="result">
Percentage: <%= String.format("%.2f", percentage) %>%
</p>

<% if (percentage >= 40) { %>
    <h3 style="color:green;">Congratulations! You Passed!</h3>
<% } else { %>
    <h3 style="color:red;">Better Luck Next Time!</h3>
<% } %>

<button onclick="location.href='studentDashboard.jsp'">
Back to Dashboard
</button>

<% } else { %>

<h2>Result Not Found</h2>
<button onclick="location.href='studentDashboard.jsp'">
Back to Dashboard
</button>

<% } %>

</div>

</body>
</html>
