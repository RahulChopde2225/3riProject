package pck;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class UpdateCourseServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("course_name");
        String duration = request.getParameter("duration");
        String fees = request.getParameter("fees");
        String description = request.getParameter("description");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/3RI3", "root", "Rahul@2225");

            PreparedStatement ps = con.prepareStatement(
                "UPDATE course SET course_name=?, duration=?, fees=?, description=? WHERE id=?");
            ps.setString(1, name);
            ps.setString(2, duration);
            ps.setDouble(3, Double.parseDouble(fees));
            ps.setString(4, description);
            ps.setInt(5, id);

            ps.executeUpdate();
            con.close();
            response.sendRedirect("ViewCourseServlet");
        } catch (Exception e) {
            e.printStackTrace(response.getWriter());
        }
    }
}
