package pck;

import java.io.IOException;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


public class AddBatchServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String batchName = request.getParameter("batch_name");
        String course = request.getParameter("course_name");
        String start = request.getParameter("start_date"); // expected yyyy-MM-dd
        String end = request.getParameter("end_date");

        int status = 0;

        try (Connection con = DBConnect.getCon()) {
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO Batch (batch_name, course_name, start_date, end_date) VALUES (?, ?, ?, ?)"
            );

            ps.setString(1, batchName);
            ps.setString(2, course);
            ps.setDate(3, Date.valueOf(start)); // yyyy-MM-dd -> java.sql.Date
            ps.setDate(4, Date.valueOf(end));

            status = ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }

        if (status > 0) {
            response.sendRedirect("view_batch?msg=added");
        } else {
            response.sendRedirect("batch.jsp?msg=error");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("batch.jsp");
    }
}
