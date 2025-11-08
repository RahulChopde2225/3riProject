package pck;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

//@WebServlet("/DeleteEmployeeServlet")
public class DeleteEmployeeServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/3RI3", "root", "Rahul@2225");

            PreparedStatement ps = con.prepareStatement("DELETE FROM Employee WHERE id=?");
            ps.setInt(1, id);

            int rows = ps.executeUpdate();
            ps.close();
            con.close();

            if (rows > 0) {
                // redirect back to list
                response.sendRedirect("ViewEmployeeServlet");
            } else {
                response.getWriter().println("<h3 style='color:red;text-align:center;'>Employee not found.</h3>");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3 style='color:red;'>" + e.getMessage() + "</h3>");
        }
    }
}
