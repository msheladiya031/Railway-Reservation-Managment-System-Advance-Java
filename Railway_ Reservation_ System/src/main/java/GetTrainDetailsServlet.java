

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

/**
 * Servlet implementation class GetTrainDetailsServlet
 */
@WebServlet("/GetTrainDetailsServlet")
public class GetTrainDetailsServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public GetTrainDetailsServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int trainId = Integer.parseInt(request.getParameter("trainId"));
        response.setContentType("application/json");

        try (Connection conn = db.DatabaseConnection.getConnection();
            PreparedStatement stmt = conn.prepareStatement("SELECT name, route, fare, seat_availability FROM trains WHERE id = ?")) {
            stmt.setInt(1, trainId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                String json = String.format(
                    "{\"name\":\"%s\", \"route\":\"%s\", \"fare\":%f, \"seat_availability\":%d}",
                    rs.getString("name"), rs.getString("route"), rs.getDouble("fare"), rs.getInt("seat_availability")
                );
                response.getWriter().write(json);
            } else {
                response.getWriter().write("{}");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("{}");
        }
    }

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
