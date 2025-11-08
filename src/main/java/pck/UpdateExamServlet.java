package pck;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class UpdateExamServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        int id = Integer.parseInt(request.getParameter("id"));
        String examName = request.getParameter("examName");
        String moduleName = request.getParameter("moduleName");
        String date = request.getParameter("date");
        String time = request.getParameter("time");
        String examiner = request.getParameter("examiner");

        try (Connection con = DBConnect.getCon();
             PreparedStatement ps = con.prepareStatement(
                 "UPDATE exam SET exam_name=?, module_name=?, exam_date=?, exam_time=?, examiner=? WHERE id=?"
             )) {

            ps.setString(1, examName);
            ps.setString(2, moduleName);
            ps.setDate(3, java.sql.Date.valueOf(date));
            ps.setTime(4, java.sql.Time.valueOf(time + ":00"));
            ps.setString(5, examiner);
            ps.setInt(6, id);
            ps.executeUpdate();
        } catch (Exception ex) {
            ex.printStackTrace();
        }

        response.sendRedirect("viewExam");
    }
}
