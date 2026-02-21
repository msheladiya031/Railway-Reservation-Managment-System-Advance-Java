<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%
    HttpSession sessionUser = request.getSession();
    sessionUser.setAttribute("redirectAfterLogin", "admin_view_trains.jsp");
    String adminName = (String) sessionUser.getAttribute("adminName");
    String adminEmail = (String) sessionUser.getAttribute("adminEmail");

    if (adminEmail == null) {
        response.sendRedirect("login.jsp");
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Train Schedule</title>
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <style>
        body {
            background-color: #f8f9fa;
        }
        .card {
            border-radius: 1rem;
        }
        .table th, .table td {
            vertical-align: middle;
            font-size: 0.95rem;
        }
        @media (max-width: 576px) {
            .table th, .table td {
                font-size: 0.85rem;
                white-space: nowrap;
            }
        }
    </style>
</head>
<body>
    <div class="container py-4">
    	<div>
                <a href="admin_dashboard.jsp" class="btn btn-secondary mb-2">Back to Dashboard</a>
            </div>
        <div class="card shadow-sm p-4">
            <h2 class="text-center">Available Train Schedule</h2>

            <% 
                String successMessage = (String) sessionUser.getAttribute("successMessage");
                if (successMessage != null) { 
                    sessionUser.removeAttribute("successMessage"); 
            %>
                <div class="alert alert-success text-center">
                    <%= successMessage %>
                </div>
            <% } %>

            <% 
                String errorMessage = (String) sessionUser.getAttribute("errorMessage");
                if (errorMessage != null) { 
                    sessionUser.removeAttribute("errorMessage"); 
            %>
                <div class="alert alert-danger text-center">
                    <%= errorMessage %>
                </div>
            <% } %>
            <div class="table-responsive mt-4">
                <table class="table table-bordered table-hover table-striped">
                    <thead class="table-dark text-center">
                        <tr>
                            <th>ID</th>
                            <th>Train No</th>
                            <th>Name</th>
                            <th>Type</th>
                            <th>Departure</th>
                            <th>Dep. Time</th>
                            <th>Arrival</th>
                            <th>Arr. Time</th>
                            <th>Duration</th>
                            <th>Seats</th>
                            <th>Fare</th>
                            <th>Status</th>
                            <th>Route</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            Connection conn = db.DatabaseConnection.getConnection();
                            Statement stmt = conn.createStatement();
                            ResultSet rs = stmt.executeQuery("SELECT * FROM trains");
                            while (rs.next()) {
                        %>
                        <tr class="text-center">
                            <td><%= rs.getInt("id") %></td>
                            <td><%= rs.getString("train_number") %></td>
                            <td><%= rs.getString("name") %></td>
                            <td><%= rs.getString("train_type") %></td>
                            <td><%= rs.getString("departure") %></td>
                            <td><%= rs.getString("departure_time") %></td>
                            <td><%= rs.getString("arrival") %></td>
                            <td><%= rs.getString("arrival_time") %></td>
                            <td><%= rs.getString("duration") %></td>
                            <td><%= rs.getInt("seat_availability") %></td>
                            <td><%= rs.getDouble("fare") %></td>
                            <td><%= rs.getString("status") %></td>
                            <td><%= rs.getString("route") %></td>
                            <td>
                                <a href="DeleteTrainServlet?id=<%= rs.getInt("id") %>" class="btn btn-sm btn-danger">Delete</a>
                            </td>
                        </tr>
                        <%
                            }
                            conn.close();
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
