package pck;

import java.io.IOException;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class UpdateBatchServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        int id = Integer.parseInt(request.getParameter("id"));
        String batchName = request.getParameter("batch_name");
        String course = request.getParameter("course_name"); // correct name
        String start = request.getParameter("start_date");
        String end = request.getParameter("end_date");

        int status = 0;
        try (Connection con = DBConnect.getCon()) {
            PreparedStatement ps = con.prepareStatement(
                "UPDATE Batch SET batch_name = ?, course_name = ?, start_date = ?, end_date = ? WHERE id = ?"
            );
            ps.setString(1, batchName);
            ps.setString(2, course);
            ps.setDate(3, Date.valueOf(start));
            ps.setDate(4, Date.valueOf(end));
            ps.setInt(5, id);

            status = ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }

        if (status > 0) {
            response.sendRedirect("view_batch?msg=updated"); // redirect to correct servlet
        } else {
            response.sendRedirect("editBatch?id=" + id + "&msg=error");
        }
    }
}
