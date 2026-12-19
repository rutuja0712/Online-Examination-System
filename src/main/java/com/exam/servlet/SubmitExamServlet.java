
package com.exam.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.exam.util.DBConnection;

@WebServlet("/SubmitExamServlet")
public class SubmitExamServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("studentId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int studentId = (Integer) session.getAttribute("studentId");

        String[] questionIds = request.getParameterValues("questionId");

        if (questionIds == null || questionIds.length == 0) {
            response.sendRedirect("exam.jsp");
            return;
        }

        int totalQuestions = 0;
        int correctAnswers = 0;

        String checkSql = "SELECT correct_option FROM questions WHERE question_id=?";

        String insertSql = "INSERT INTO results "
                + "(student_id, total_questions, correct_answers, marks, percentage) "
                + "VALUES (?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection()) {

            for (String questionId : questionIds) {

                int id = Integer.parseInt(questionId);

                try (PreparedStatement ps = con.prepareStatement(checkSql)) {

                    ps.setInt(1, id);

                    try (ResultSet rs = ps.executeQuery()) {

                        if (rs.next()) {

                            totalQuestions++;

                            String correctOption = rs.getString("correct_option");
                            String selectedAnswer = request.getParameter("answer_" + id);

                            if (correctOption.equalsIgnoreCase(selectedAnswer == null ? "" : selectedAnswer)) {
                                correctAnswers++;
                            }
                        }
                    }
                }
            }

            double percentage = totalQuestions > 0
                    ? (correctAnswers * 100.0) / totalQuestions : 0;

            try (PreparedStatement ps = con.prepareStatement(
                    insertSql, Statement.RETURN_GENERATED_KEYS)) {

                ps.setInt(1, studentId);
                ps.setInt(2, totalQuestions);
                ps.setInt(3, correctAnswers);
                ps.setInt(4, correctAnswers);
                ps.setDouble(5, percentage);

                ps.executeUpdate();

                try (ResultSet rs = ps.getGeneratedKeys()) {

                    if (rs.next()) {
                        int resultId = rs.getInt(1);
                        response.sendRedirect("result.jsp?resultId=" + resultId);
                    } else {
                        response.sendError(500, "Unable to save examination result.");
                    }
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(500, "Examination submission failed.");
        }
    }
}
