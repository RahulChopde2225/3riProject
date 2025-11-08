package pck;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

//@WebServlet("/AddEmployeeController")
public class AddEmployeeServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fullName = request.getParameter("emp_name");
        String designation = request.getParameter("emp_designation");
        String department = request.getParameter("emp_department");
        String contact = request.getParameter("emp_phone");
        String email = request.getParameter("emp_email");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/3RI3", "root", "Rahul@2225");

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO Employee (full_name, designation, department, contact_no, email) VALUES (?, ?, ?, ?, ?)"
            );
            ps.setString(1, fullName);
            ps.setString(2, designation);
            ps.setString(3, department);
            ps.setString(4, contact);
            ps.setString(5, email);

            int rows = ps.executeUpdate();

            ps.close();
            con.close();

            if (rows > 0) {
                response.sendRedirect("ViewEmployeeServlet");
            } else {
                response.getWriter().println("<h3 style='color:red;'>Failed to add employee.</h3>");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3 style='color:red;'>" + e.getMessage() + "</h3>");
        }
    }
}
