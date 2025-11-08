package pck;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class UpdateModuleServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String moduleName = request.getParameter("module_name");
        String courseName = request.getParameter("course_name");
        String creditHours = request.getParameter("credit_hours");
        String instructor = request.getParameter("instructor");

        try {
            Connection con = DBConnect.getCon();
            PreparedStatement ps = con.prepareStatement(
                "UPDATE module SET module_name=?, course_name=?, credit_hours=?, instructor=? WHERE id=?"
            );
            ps.setString(1, moduleName);
            ps.setString(2, courseName);
            ps.setString(3, creditHours);
            ps.setString(4, instructor);
            ps.setInt(5, id);
            ps.executeUpdate();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("viewmodule.jsp");
    }
}
