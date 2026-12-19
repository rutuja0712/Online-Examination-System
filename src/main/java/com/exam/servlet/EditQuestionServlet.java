
package com.exam.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.exam.util.DBConnection;

@WebServlet("/EditQuestionServlet")
public class EditQuestionServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("adminId") == null) {
            response.sendRedirect("adminLogin.jsp");
            return;
        }

        try {
            int id = Integer.parseInt(request.getParameter("id"));

            String question = request.getParameter("question");
            String a = request.getParameter("optionA");
            String b = request.getParameter("optionB");
            String c = request.getParameter("optionC");
            String d = request.getParameter("optionD");
            String correct = request.getParameter("correctOption");

            String sql = "UPDATE questions SET question_text=?, "
                    + "option_a=?, option_b=?, option_c=?, option_d=?, "
                    + "correct_option=? WHERE question_id=?";

            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, question);
                ps.setString(2, a);
                ps.setString(3, b);
                ps.setString(4, c);
                ps.setString(5, d);
                ps.setString(6, correct);
                ps.setInt(7, id);

                ps.executeUpdate();
            }

            response.sendRedirect("viewQuestions.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(500, "Unable to update question.");
        }
    }
}
