package pck;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class ViewExamServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        ArrayList<Exam> list = new ArrayList<>();
        try (Connection con = DBConnect.getCon();
             PreparedStatement ps = con.prepareStatement("SELECT * FROM exam ORDER BY id DESC");
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Exam e = new Exam();
                e.setId(rs.getInt("id"));
                e.setExamName(rs.getString("exam_name"));
                e.setModuleName(rs.getString("module_name"));
                e.setDate(rs.getDate("exam_date").toString());
                e.setTime(rs.getTime("exam_time").toString().substring(0,5));
                e.setExaminer(rs.getString("examiner"));
                list.add(e);
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }

        request.setAttribute("examList", list);
        RequestDispatcher rd = request.getRequestDispatcher("view_exam.jsp");
        rd.forward(request, response);
    }
}
