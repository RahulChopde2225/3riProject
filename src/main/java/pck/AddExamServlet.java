package pck;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


public class AddExamServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String examName = request.getParameter("examName");
        String moduleName = request.getParameter("moduleName");
        String date = request.getParameter("date");
        String time = request.getParameter("time");
        String examiner = request.getParameter("examiner");

        int status = 0;

        try (Connection con = DBConnect.getCon()) {

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO exam (exam_name, module_name, exam_date, exam_time, examiner) VALUES (?, ?, ?, ?, ?)"
            );

            ps.setString(1, examName);
            ps.setString(2, moduleName);
            ps.setString(3, date);
            ps.setString(4, time);
            ps.setString(5, examiner);

            status = ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        if (status > 0) {
            // ✅ Success
            response.sendRedirect("viewExam?msg=success");
        } else {
            // ❌ Failure
            response.sendRedirect("exam.jsp?msg=error");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("exam.jsp");
    }
}
