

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
 * Servlet implementation class DeleteTrainServlet
 */
@WebServlet("/DeleteTrainServlet")
public class DeleteTrainServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public DeleteTrainServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String trainId = request.getParameter("id");

        if (trainId == null || trainId.isEmpty()) {
            session.setAttribute("errorMessage", "Invalid Ticket ID.");
        } else {
            try (Connection conn = db.DatabaseConnection.getConnection();
                 PreparedStatement stmt = conn.prepareStatement("DELETE FROM trains WHERE id = ?")) {
                
                stmt.setInt(1, Integer.parseInt(trainId));
                int rowsDeleted = stmt.executeUpdate();

                if (rowsDeleted > 0) {
                    session.setAttribute("successMessage", "Train canceled successfully.");
                } else {
                    session.setAttribute("errorMessage", "Train not found.");
                }
            } catch (Exception e) {
            	session.setAttribute("errorMessage", "Database error Please Try Again later!");
            }
        }

        response.sendRedirect("admin_view_trains.jsp");
    }

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
