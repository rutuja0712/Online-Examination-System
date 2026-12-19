
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="com.exam.util.DBConnection" %>

<%
if (session.getAttribute("adminId") == null) {
    response.sendRedirect("adminLogin.jsp");
    return;
}

int id = Integer.parseInt(request.getParameter("id"));

String question = "";
String a = "";
String b = "";
String c = "";
String d = "";
String correct = "";

try (Connection con = DBConnection.getConnection();
     PreparedStatement ps = con.prepareStatement(
         "SELECT * FROM questions WHERE question_id=?")) {

    ps.setInt(1, id);

    ResultSet rs = ps.executeQuery();

    if (rs.next()) {
        question = rs.getString("question_text");
        a = rs.getString("option_a");
        b = rs.getString("option_b");
        c = rs.getString("option_c");
        d = rs.getString("option_d");
        correct = rs.getString("correct_option");
    } else {
        response.sendRedirect("viewQuestions.jsp");
        return;
    }

} catch (Exception e) {
    e.printStackTrace();
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Question</title>

<style>
body {
    font-family: Arial;
    background: #eef2f7;
    display: flex;
    justify-content: center;
    padding: 30px;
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

<h2>Edit Question</h2>

<form action="EditQuestionServlet" method="post">

    <input type="hidden" name="id" value="<%= id %>">

    <textarea name="question" required><%= question %></textarea>

    <input type="text" name="optionA" value="<%= a %>" required>

    <input type="text" name="optionB" value="<%= b %>" required>

    <input type="text" name="optionC" value="<%= c %>" required>

    <input type="text" name="optionD" value="<%= d %>" required>

    <label>Correct Answer:</label>

    <select name="correctOption" required>
        <option value="A" <%= "A".equals(correct) ? "selected" : "" %>>Option A</option>
        <option value="B" <%= "B".equals(correct) ? "selected" : "" %>>Option B</option>
        <option value="C" <%= "C".equals(correct) ? "selected" : "" %>>Option C</option>
        <option value="D" <%= "D".equals(correct) ? "selected" : "" %>>Option D</option>
    </select>

    <button type="submit">Update Question</button>

</form>

</div>
</body>
</html>
