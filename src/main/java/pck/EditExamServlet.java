package pck;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class EditExamServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");
        if (idStr == null) {
            response.sendRedirect("viewExam");
            return;
        }
        int id = Integer.parseInt(idStr);
        try (Connection con = DBConnect.getCon();
             PreparedStatement ps = con.prepareStatement("SELECT * FROM exam WHERE id = ?")) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Exam e = new Exam();
                    e.setId(rs.getInt("id"));
                    e.setExamName(rs.getString("exam_name"));
                    e.setModuleName(rs.getString("module_name"));
                    e.setDate(rs.getDate("exam_date").toString());
                    e.setTime(rs.getTime("exam_time").toString().substring(0,5));
                    e.setExaminer(rs.getString("examiner"));
                    request.setAttribute("exam", e);
                    RequestDispatcher rd = request.getRequestDispatcher("edit_exam.jsp");
                    rd.forward(request, response);
                    return;
                }
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }

        response.sendRedirect("viewExam");
    }
}
