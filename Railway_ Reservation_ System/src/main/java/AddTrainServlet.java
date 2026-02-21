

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
 * Servlet implementation class AddTrainServlet
 */
@WebServlet("/AddTrainServlet")
public class AddTrainServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public AddTrainServlet() {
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
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String trainNumber = request.getParameter("train_number");
        String name = request.getParameter("name");
        String trainType = request.getParameter("train_type");
        String departure = request.getParameter("departure");
        String departureTime = request.getParameter("departure_time");
        String arrival = request.getParameter("arrival");
        String arrivalTime = request.getParameter("arrival_time");
        String duration = request.getParameter("duration");
        int seatAvailability = Integer.parseInt(request.getParameter("seat_availability"));
        double fare = Double.parseDouble(request.getParameter("fare"));
        String status = request.getParameter("status");
        String route = request.getParameter("route");

        HttpSession session = request.getSession();

        try (Connection conn = db.DatabaseConnection.getConnection()) {
            String sql = "INSERT INTO trains (train_number, name, train_type, departure, departure_time, arrival, arrival_time, duration, seat_availability, fare, status, route) "
                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, trainNumber);
            ps.setString(2, name);
            ps.setString(3, trainType);
            ps.setString(4, departure);
            ps.setString(5, departureTime);
            ps.setString(6, arrival);
            ps.setString(7, arrivalTime);
            ps.setString(8, duration);
            ps.setInt(9, seatAvailability);
            ps.setDouble(10, fare);
            ps.setString(11, status);
            ps.setString(12, route);

            int rowsInserted = ps.executeUpdate();

            if (rowsInserted > 0) {
                session.setAttribute("successMessage", "Train added successfully!");
                response.sendRedirect("admin_view_trains.jsp");
            } else {
                session.setAttribute("errorMessage", "Failed to add train.");
                response.sendRedirect("admin_add_train.jsp");
            }

            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "Database error Please Try Again later!");
            response.sendRedirect("admin_add_train.jsp");
        }
    }

}
