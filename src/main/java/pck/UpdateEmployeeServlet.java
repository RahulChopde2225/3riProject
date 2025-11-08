package pck;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/UpdateEmployeeServlet")
public class UpdateEmployeeServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("emp_name");
        String designation = request.getParameter("emp_designation");
        String department = request.getParameter("emp_department");
        String contact = request.getParameter("emp_phone");
        String email = request.getParameter("emp_email");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/3RI3", "root", "root");

            PreparedStatement ps = con.prepareStatement(
                "UPDATE Employee SET full_name=?, designation=?, department=?, contact_no=?, email=? WHERE id=?");
            ps.setString(1, name);
            ps.setString(2, designation);
            ps.setString(3, department);
            ps.setString(4, contact);
            ps.setString(5, email);
            ps.setInt(6, id);

            int rows = ps.executeUpdate();
            con.close();

            if (rows > 0) {
                response.sendRedirect("ViewEmployeeServlet");
            } else {
                response.getWriter().println("Update failed.");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
