package pck;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class ViewEmployeeServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        ArrayList<Employee> empList = new ArrayList<>();
        try {
            Connection con = DBConnect.getCon();
            PreparedStatement ps = con.prepareStatement("SELECT * FROM Employee");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Employee e = new Employee();
                e.setId(rs.getInt("id"));
                e.setFullName(rs.getString("full_name"));
                e.setDesignation(rs.getString("designation"));
                e.setDepartment(rs.getString("department"));
                e.setContactNo(rs.getString("contact_no"));
                e.setEmail(rs.getString("email"));
                empList.add(e);
            }
            request.setAttribute("employees", empList);
            request.getRequestDispatcher("viewEmployee.jsp").forward(request, response);
        } catch (Exception ex) {
            ex.printStackTrace();
            response.getWriter().println("Error: " + ex.getMessage());
        }
    }
}
