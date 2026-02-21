

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

/**
 * Servlet implementation class CancelTicketServlet
 */
@WebServlet("/CancelTicketServlet")
public class CancelTicketServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public CancelTicketServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String pnrNumber = request.getParameter("pnrNumber");
        String trainIdStr = request.getParameter("trainId");
        String isAdmin = request.getParameter("admin");	

        if (pnrNumber == null || pnrNumber.isEmpty()) {
            session.setAttribute("errorMessage", "Invalid Ticket ID.");
        } else {
            try (Connection conn = db.DatabaseConnection.getConnection();
                 PreparedStatement stmt = conn.prepareStatement("DELETE FROM tickets WHERE pnr_number = ?")) {

                stmt.setString(1, (pnrNumber));
                int rowsDeleted = stmt.executeUpdate();

                if (rowsDeleted > 0) {
                    int trainId = Integer.parseInt(trainIdStr);

                    try (PreparedStatement updateStmt = conn.prepareStatement("UPDATE trains SET seat_availability = seat_availability + 1 WHERE id = ?")) {
                        updateStmt.setInt(1, trainId);
                        updateStmt.executeUpdate();
                    }

                    session.setAttribute("successMessage", "Ticket canceled successfully.");
                } else {
                    session.setAttribute("errorMessage", "Ticket not found.");
                }
            } catch (Exception e) {
                e.printStackTrace();
                session.setAttribute("errorMessage", "Database error. Please try again later!");
            }
        }

        response.sendRedirect(getRedirectPage(isAdmin));
    }
    
    private String getRedirectPage(String isAdmin) {
    	return "true".equals(isAdmin) ? "admin_view_booked_tickets.jsp" : "show_tickets.jsp";
    }

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
