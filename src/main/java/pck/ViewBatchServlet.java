package pck;

import java.io.IOException;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/view_batch")
public class ViewBatchServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Batch> batches = new ArrayList<>();
        try (Connection con = DBConnect.getCon()) {
            Statement stmt = con.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT * FROM Batch");
            while (rs.next()) {
                Batch b = new Batch();
                b.setId(rs.getInt("id"));
                b.setBatchName(rs.getString("batch_name"));
                b.setCourse(rs.getString("course_name"));
                b.setStartDate(rs.getDate("start_date"));
                b.setEndDate(rs.getDate("end_date"));
                batches.add(b);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("batches", batches);
        request.getRequestDispatcher("view_batch.jsp").forward(request, response);
    }
}
