package pck;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class DeleteExamServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");
        if (idStr != null) {
            int id = Integer.parseInt(idStr);
            try (Connection con = DBConnect.getCon();
                 PreparedStatement ps = con.prepareStatement("DELETE FROM exam WHERE id = ?")) {
                ps.setInt(1, id);
                ps.executeUpdate();
            } catch (Exception ex) {
                ex.printStackTrace();
            }
        }
        response.sendRedirect("viewExam");
    }
}
