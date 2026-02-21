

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
 * Servlet implementation class BookTicketServlet
 */
@WebServlet("/BookTicketServlet")
public class BookTicketServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public BookTicketServlet() {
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
	
	public static String generatePnr() {
    	long pnrNumber = 1000000000L + (long)(Math.random() * 9000000000L);
    	return String.valueOf(pnrNumber);
    }
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();

        try (Connection conn = db.DatabaseConnection.getConnection()) {
            String userEmail = (String) session.getAttribute("userEmail");

            if (userEmail == null || userEmail.isEmpty()) {
                session.setAttribute("errorMessage", "Session expired. Please log in again.");
                response.sendRedirect("login.jsp");
                return;
            }

            String trainIdStr = request.getParameter("train_id");
            if (trainIdStr == null || trainIdStr.isEmpty()) {
                session.setAttribute("errorMessage", "Please select a valid train.");
                response.sendRedirect("book_ticket.jsp");
                return;
            }

            int trainId = Integer.parseInt(trainIdStr);
            int availableSeats = 0;
            int randomSeat = -1;
            String pnrNumber = generatePnr();
            
            try (PreparedStatement seatStmt = conn.prepareStatement("SELECT seat_availability FROM trains WHERE id = ?")) {
                seatStmt.setInt(1, trainId);
                ResultSet rs = seatStmt.executeQuery();
                if (rs.next()) {
                    availableSeats = rs.getInt("seat_availability");
                }
            }
            
            if (availableSeats <= 0) {
                session.setAttribute("errorMessage", "No seats available for this train.");
                response.sendRedirect("book_ticket.jsp");
                return;
            }
            
            randomSeat = (int) (Math.random() * availableSeats) + 1;

            try (PreparedStatement stmt = conn.prepareStatement("INSERT INTO tickets(user_email, train_id, passenger_name, age, gender, seat, seat_number, journey_date, pnr_number) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)")) {
                stmt.setString(1, userEmail);
                stmt.setInt(2, trainId);
                stmt.setString(3, request.getParameter("passenger_name"));
                stmt.setInt(4, Integer.parseInt(request.getParameter("age")));
                stmt.setString(5, request.getParameter("gender"));
                stmt.setString(6, request.getParameter("seat"));
                stmt.setInt(7, randomSeat);
                stmt.setString(8, request.getParameter("journey_date"));
                stmt.setString(9, pnrNumber);

                int rowsInserted = stmt.executeUpdate();
                if (rowsInserted > 0) {
                	try (PreparedStatement updateStmt = conn.prepareStatement("UPDATE trains SET seat_availability = seat_availability - 1 WHERE id = ?")) {
                        updateStmt.setInt(1, trainId);
                        updateStmt.executeUpdate();
                    }
                    session.setAttribute("successMessage", "You successfully booked a ticket!");
                    response.sendRedirect("show_tickets.jsp");
                } else {
                    session.setAttribute("errorMessage", "Failed to book the ticket.");
                    response.sendRedirect("book_ticket.jsp");
                }
            }
        } catch (NumberFormatException e) {
            session.setAttribute("errorMessage", "Invalid input format.");
            response.sendRedirect("book_ticket.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "Database error Please Try Again later!");
            response.sendRedirect("book_ticket.jsp");
        }
    }
}
