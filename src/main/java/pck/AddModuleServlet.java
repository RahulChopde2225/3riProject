package pck;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class AddModuleServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	
    	String moduleId = request.getParameter("module_id");
        String moduleName = request.getParameter("module_name");
        String courseName = request.getParameter("course_name");
        String creditHours = request.getParameter("credit_hours");
        String instructor = request.getParameter("instructor");
        
        try {
            Connection con = DBConnect.getCon();
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO module(module_id ,module_name, course_name, credit_hours, instructor) VALUES (?, ?, ?, ?)"
            );
            ps.setString(1, moduleName);
            ps.setString(2, courseName);
            ps.setInt(3, Integer.parseInt(creditHours));
            ps.setString(4, instructor);
            ps.executeUpdate();
            con.close();
            System.out.println("✅ Module added successfully!");
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("viewmodule.jsp");
    }
}
