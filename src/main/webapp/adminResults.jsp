
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.exam.util.DBConnection" %>

<%
    if (session.getAttribute("adminId") == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Student Results</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: #f3f4f6;
        margin: 0;
        padding: 30px;
    }

    .container {
        max-width: 1100px;
        margin: auto;
        background: white;
        padding: 25px;
        border-radius: 12px;
        box-shadow: 0 3px 12px rgba(0,0,0,0.1);
    }

    h2 {
        text-align: center;
        color: #263b70;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 25px;
    }

    th, td {
        padding: 13px;
        border: 1px solid #ddd;
        text-align: center;
    }

    th {
        background: #263b70;
        color: white;
    }

    tr:nth-child(even) {
        background: #f5f6fa;
    }

    .back {
        display: inline-block;
        margin-top: 22px;
        padding: 10px 18px;
        background: #263b70;
        color: white;
        text-decoration: none;
        border-radius: 6px;
    }

    .empty {
        text-align: center;
        padding: 25px;
    }
</style>
</head>

<body>

<div class="container">

    <h2>All Student Examination Results</h2>

    <table>
        <tr>
            <th>Result ID</th>
            <th>Student ID</th>
            <th>Student Name</th>
            <th>Total Questions</th>
            <th>Correct Answers</th>
            <th>Marks</th>
            <th>Percentage</th>
            <th>Exam Date</th>
        </tr>

        <%
        try {
            con = DBConnection.getConnection();

            String sql =
                "SELECT r.*, s.name " +
                "FROM results r " +
                "INNER JOIN student s ON r.student_id = s.student_id " +
                "ORDER BY r.exam_date DESC";

            ps = con.prepareStatement(sql);
            rs = ps.executeQuery();

            boolean found = false;

            while (rs.next()) {
                found = true;
        %>

        <tr>
            <td><%= rs.getInt("result_id") %></td>
            <td><%= rs.getInt("student_id") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getInt("total_questions") %></td>
            <td><%= rs.getInt("correct_answers") %></td>
            <td><%= rs.getInt("marks") %></td>
            <td><%= rs.getDouble("percentage") %>%</td>
            <td><%= rs.getTimestamp("exam_date") %></td>
        </tr>

        <%
            }

            if (!found) {
        %>

        <tr>
            <td colspan="8" class="empty">
                No examination results available yet.
            </td>
        </tr>

        <%
            }

        } catch (Exception e) {
            out.println("<tr><td colspan='8'>Error: " + e.getMessage() + "</td></tr>");
        } finally {
            if (rs != null) try { rs.close(); } catch (Exception e) {}
            if (ps != null) try { ps.close(); } catch (Exception e) {}
            if (con != null) try { con.close(); } catch (Exception e) {}
        }
        %>

    </table>

    <a href="adminDashboard.jsp" class="back">Back to Dashboard</a>

</div>

</body>
</html>
