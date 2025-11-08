package pck;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class EditBatchServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Batch batch = null;

        try (Connection con = DBConnect.getCon()) {
            PreparedStatement ps = con.prepareStatement(
                "SELECT id, batch_name, course_name, start_date, end_date FROM Batch WHERE id=?"
            );
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                batch = new Batch();
                batch.setId(rs.getInt("id"));
                batch.setBatchName(rs.getString("batch_name"));
                batch.setCourse(rs.getString("course_name")); // correct column name
                batch.setStartDate(rs.getDate("start_date"));
                batch.setEndDate(rs.getDate("end_date"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("batch", batch);
        request.getRequestDispatcher("edit_batch.jsp").forward(request, response);
    }
}
