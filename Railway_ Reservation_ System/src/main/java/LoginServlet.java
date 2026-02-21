

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

/**
 * Servlet implementation class LoginServlet
 */
@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public LoginServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try (Connection conn = db.DatabaseConnection.getConnection()) {
            PreparedStatement checkEmailStmt = conn.prepareStatement("SELECT name, email FROM users WHERE email = ?");
            checkEmailStmt.setString(1, email);
            ResultSet emailRs = checkEmailStmt.executeQuery();

            if("admin@gmail.com".equals(email) && "123".equals(password)) {
            	HttpSession session = request.getSession();
            	session.setAttribute("adminName", "admin");
                session.setAttribute("adminEmail", email);
                response.sendRedirect("admin_dashboard.jsp");
                return;
            }
            
            if (!emailRs.next()) {
                request.setAttribute("errorMessage", "User does not exist.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
                return;
            }
            
            PreparedStatement stmt = conn.prepareStatement("SELECT name, email FROM users WHERE email = ? AND password = ?");
            stmt.setString(1, email);
            stmt.setString(2, password);
            ResultSet rs = stmt.executeQuery();
            
            HttpSession session = request.getSession();
            String redirectURL = (String) session.getAttribute("redirectAfterLogin");

            if (rs.next()) {
                String name = rs.getString("name");
                session.setAttribute("userName", name);
                session.setAttribute("userEmail", email);
                if (redirectURL != null) {
                    session.removeAttribute("redirectAfterLogin");
                    response.sendRedirect(redirectURL);
                } else {
                    response.sendRedirect("dashboard.jsp");
                }
            } else {
                request.setAttribute("errorMessage", "Invalid password.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }
        } catch (Exception e) {
        	request.setAttribute("errorMessage", "Database error Please Try Again later!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }

}
