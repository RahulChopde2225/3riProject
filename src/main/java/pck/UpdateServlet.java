package pck;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class UpdateServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String full_name = request.getParameter("full_name");
        String address = request.getParameter("address");
        String mobile_no = request.getParameter("mobile_no");
        String course = request.getParameter("course");
        String gender = request.getParameter("gender");
        String languages = request.getParameter("languages");

        try {
            Connection con = DBConnect.getCon();
            PreparedStatement ps = con.prepareStatement(
                "UPDATE Student SET full_name=?, address=?, mobile_no=?, course=?, gender=?, languages=? WHERE id=?");
            ps.setString(1, full_name);
            ps.setString(2, address);
            ps.setString(3, mobile_no);
            ps.setString(4, course);
            ps.setString(5, gender);
            ps.setString(6, languages);
            ps.setInt(7, id);

            int i = ps.executeUpdate();
            if (i > 0) {
                response.sendRedirect("ViewStudentServlet");
            } else {
                response.getWriter().println("Update failed!");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
