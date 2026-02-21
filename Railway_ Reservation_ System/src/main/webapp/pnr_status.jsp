<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="db.DatabaseConnection" %>

<%
    HttpSession sessionUser = request.getSession();
    sessionUser.setAttribute("redirectAfterLogin", "pnr_status.jsp");
    String userEmail = (String) sessionUser.getAttribute("userEmail");

    if (userEmail == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Check PNR Status</title>
    <meta name="viewport" content="width=device-width, initial-scale=1"> <!-- Mobile Friendly -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .detail-label {
            font-weight: 600;
            color: #333;
        }
        .ticket-card {
            margin-bottom: 1.5rem;
        }
    </style>
</head>
<body class="bg-light">
    <div class="container my-4">
        <div class="mb-3">
            <a href="dashboard.jsp" class="btn btn-secondary">&larr; Back to Dashboard</a>
        </div>

        <div class="card shadow-sm p-4">
            <h2 class="text-center mb-4">Check Your PNR Status</h2>

            <form action="pnr_status.jsp" method="get" class="mb-4">
                <div class="input-group">
                    <input type="text" name="pnr_number" class="form-control" placeholder="Enter 10-digit PNR Number" required>
                    <button type="submit" class="btn btn-primary">Check Status</button>
                </div>
            </form>

            <%
                String pnr = request.getParameter("pnr_number");

                if (pnr != null && !pnr.trim().isEmpty()) {
                    try (Connection conn = DatabaseConnection.getConnection();
                         PreparedStatement stmt = conn.prepareStatement(
                            "SELECT t.*, tr.train_number, tr.name AS train_name, tr.train_type, tr.departure, " +
                            "tr.arrival, tr.departure_time, tr.arrival_time, tr.duration, tr.status, tr.fare " +
                            "FROM tickets t " +
                            "JOIN trains tr ON t.train_id = tr.id " +
                            "WHERE t.pnr_number = ?")) {

                        stmt.setString(1, pnr);
                        ResultSet rs = stmt.executeQuery();

                        if (!rs.isBeforeFirst()) {
            	%>
                <div class="alert alert-warning text-center">
                    No ticket found with PNR: <strong><%= pnr %></strong>
                </div>
            	<%
                        } else {
            	%>
                <h5 class="text-success mb-4">Booking Details for PNR: <%= pnr %></h5>
                <div class="row row-cols-1 row-cols-md-2 g-4">
            	<%
                            while (rs.next()) {
            	%>
                    <div class="col">
                        <div class="card ticket-card shadow-sm h-100">
                            <div class="card-body">
                                <h5 class="card-title text-primary">
                                    <%= rs.getString("train_name") %> (<%= rs.getString("train_number") %>)
                                </h5>
                                <p><span class="detail-label">Passenger:</span> <%= rs.getString("passenger_name") %></p>
                                <p><span class="detail-label">Age/Gender:</span> <%= rs.getInt("age") %> / <%= rs.getString("gender") %></p>
                                <p><span class="detail-label">Journey Date:</span> <%= rs.getDate("journey_date") %></p>
                                <p><span class="detail-label">From:</span> <%= rs.getString("departure") %> at <%= rs.getString("departure_time") %></p>
                                <p><span class="detail-label">To:</span> <%= rs.getString("arrival") %> at <%= rs.getString("arrival_time") %></p>
                                <p><span class="detail-label">Duration:</span> <%= rs.getString("duration") %></p>
                                <p><span class="detail-label">Seat:</span> <%= rs.getString("seat") %> - <%= rs.getString("seat_number") %></p>
                                <p><span class="detail-label">Train Type:</span> <%= rs.getString("train_type") %></p>
                                <p><span class="detail-label">Status:</span> <%= rs.getString("status") %></p>
                                <p><span class="detail-label">Fare:</span> ₹<%= rs.getDouble("fare") %></p>
                            </div>
                        </div>
                    </div>
            	<%
                            }
            	%>
                </div>
            	<%
                        }
                    } catch (Exception e) {
                        out.println("<div class='alert alert-danger text-center'>Error: " + e.getMessage() + "</div>");
                    }
                }
            	%>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
