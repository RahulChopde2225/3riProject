package pck;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

//@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    public LoginServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {

    	
		PrintWriter out=res.getWriter();
		res.setContentType("text/html");
        // Read username & password from form
        String user = req.getParameter("username");
        String pass = req.getParameter("password");

        // Check credentials
        if("rahul".equals(user) && "pass".equals(pass))
    	{
    		//out.println("HELLO");
    		RequestDispatcher rd= req.getRequestDispatcher("home.jsp");
    		rd.forward(req, res);
    		
    		
    	}
    	else
    		//out.println("HELLO");
    		out.println("<h2>Incorrect Username and Password !!!! </h2>");
    	RequestDispatcher rd= req.getRequestDispatcher("login.jsp");
    	rd.include(req, res);
    	}

    }