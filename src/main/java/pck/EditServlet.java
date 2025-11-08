package pck;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class EditServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        try {
            Connection con = DBConnect.getCon();
            PreparedStatement ps = con.prepareStatement("SELECT * FROM Student WHERE id=?");
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Student s = new Student();
                s.setId(rs.getInt("id"));
                s.setName(rs.getString("full_name"));
                s.setAddress(rs.getString("address"));
                s.setMobileNo(rs.getString("mobile_no"));
                s.setCourse(rs.getString("course"));
                s.setGender(rs.getString("gender"));
                s.setLanguages(rs.getString("languages"));
                request.setAttribute("student", s);
                request.getRequestDispatcher("editStudent.jsp").forward(request, response);
            } else {
                response.getWriter().println("No record found for ID: " + id);
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
