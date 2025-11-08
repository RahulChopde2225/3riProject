package pck;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class AddCourseServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String courseName = request.getParameter("course_name");
        String duration = request.getParameter("duration");
        String fees = request.getParameter("fees");
        String description = request.getParameter("description");

        try {
            Connection con = DBConnect.getCon();
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO course (course_name, duration, fees, description) VALUES (?, ?, ?, ?)"
            );
            ps.setString(1, courseName);
            ps.setString(2, duration);
            ps.setString(3, fees);
            ps.setString(4, description);

            ps.executeUpdate();
            con.close();

            // ✅ Redirect back to course.jsp (no messages shown)
            response.sendRedirect("course.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("course.jsp");
        }
    }
}
