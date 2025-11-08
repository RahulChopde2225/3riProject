package pck;

import java.io.IOException;
import java.sql.Connection;
import java.sql.Statement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class AddStudentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("stud_name");
        String add = request.getParameter("addr");
        String ph = request.getParameter("phNo");
        String Stud_course = request.getParameter("course");
        String gen = request.getParameter("gender");
        String langs[] = request.getParameterValues("lang");
        String lan = "";

        if(langs != null){
            for (String l : langs) {
                lan += l + " ";
            }
        }

        try {
            Connection conn = DBConnect.getCon();
            Statement stmt = conn.createStatement();

            // Insert into table (AUTO_INCREMENT handles ID)
            String query = "INSERT INTO Student(full_name, address, mobile_no, course, gender, languages) " +
                           "VALUES ('" + name + "','" + add + "','" + ph + "','" + Stud_course + "','" + gen + "','" + lan.trim() + "')";
            stmt.executeUpdate(query);
            conn.close();

            // Redirect to view all students
            response.sendRedirect("ViewStudentServlet");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
