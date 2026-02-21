<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>

<%
    HttpSession sessionUser = request.getSession();
    sessionUser.setAttribute("redirectAfterLogin", "show_tickets.jsp");
    String userEmail = (String) sessionUser.getAttribute("userEmail");

    if (userEmail == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Booked Tickets</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container my-4">
        <div class="d-flex justify-content-start mb-3">
            <a href="dashboard.jsp" class="btn btn-secondary">&larr; Back to Dashboard</a>
        </div>

        <div class="card shadow-sm p-4">
            <h2 class="text-center mb-4">Your Booked Tickets</h2>

            <% 
            String successMessage = (String) sessionUser.getAttribute("successMessage");
            if (successMessage != null) { 
                sessionUser.removeAttribute("successMessage"); 
            %>
                <div class="alert alert-success text-center"> <%= successMessage %> </div>
            <% } %>

            <% 
            String errorMessage = (String) sessionUser.getAttribute("errorMessage");
            if (errorMessage != null) { 
                sessionUser.removeAttribute("errorMessage"); 
            %>
                <div class="alert alert-danger text-center"> <%= errorMessage %> </div>
            <% } %>

            <div class="table-responsive">
                <table class="table table-bordered table-striped align-middle text-center">
                    <thead class="table-dark">
                        <tr>
                            <th>Ticket ID</th>
                            <th>PNR</th>
                            <th>Train</th>
                            <th>Date</th>
                            <th>Passenger</th>
                            <th>Age</th>
                            <th>Gender</th>
                            <th>Seat</th>
                            <th>Number</th>
                            <th>Fare</th>
                            <th>Cancel</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                        try (Connection conn = db.DatabaseConnection.getConnection();
                             PreparedStatement stmt = conn.prepareStatement(
                                "SELECT t.id, tr.name, t.passenger_name, t.age, t.gender, t.seat, t.seat_number, t.train_id, tr.fare, t.journey_date, t.pnr_number " +
                                "FROM tickets t JOIN trains tr ON t.train_id = tr.id WHERE t.user_email=?"
                             )) {
                            stmt.setString(1, userEmail);
                            ResultSet rs = stmt.executeQuery();

                            boolean hasTickets = false;
                            while (rs.next()) {
                                hasTickets = true;
                        %>
                            <tr>
                                <td><%= rs.getInt("id") %></td>
                                <td><%= rs.getString("pnr_number") %></td>
                                <td><%= rs.getString("name") %></td>
                                <td><%= rs.getString("journey_date") %></td>
                                <td><%= rs.getString("passenger_name") %></td>
                                <td><%= rs.getInt("age") %></td>
                                <td><%= rs.getString("gender") %></td>
                                <td><%= rs.getString("seat") %></td>
                                <td><%= rs.getString("seat_number") %></td>
                                <td><%= rs.getDouble("fare") %></td>
                                <td>
                                    <a href="CancelTicketServlet?pnrNumber=<%= rs.getString("pnr_number") %>&trainId=<%= rs.getInt("train_id") %>" class="btn btn-sm btn-danger">
                                        Cancel
                                    </a>
                                </td>
                            </tr>
                        <%
                            }
                            if (!hasTickets) {
                        %>
                            <tr>
                                <td colspan="11" class="text-center">No tickets booked yet.</td>
                            </tr>
                        <%
                            }
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                        %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
