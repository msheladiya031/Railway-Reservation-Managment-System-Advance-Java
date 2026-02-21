<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="db.DatabaseConnection" %>
<%
    HttpSession sessionUser = request.getSession();
    sessionUser.setAttribute("redirectAfterLogin", "admin_view_trains.jsp");
    String adminEmail = (String) sessionUser.getAttribute("adminEmail");
    String adminName = (String) sessionUser.getAttribute("adminName");

    if(adminEmail == null){
        response.sendRedirect("login.jsp");
    }

    String searchPNR = request.getParameter("search_pnr");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Booked Tickets</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container py-4">
    	<div>
		     <a href="admin_dashboard.jsp" class="btn btn-secondary mb-2">Back to Dashboard</a>
		</div>
        <div class="card shadow-sm p-4">
            <h2 class="text-center mb-4">All Booked Tickets</h2>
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

            <form method="get" action="admin_view_booked_tickets.jsp">
                <div class="input-group pb-2i ">
                    <input type="text" name="search_pnr" class="form-control" placeholder="Search by PNR Number" value="<%= (searchPNR != null) ? searchPNR : "" %>">
                    <button type="submit" class="btn btn-primary">Search</button>
                    <a href="admin_view_booked_tickets.jsp" class="btn btn-secondary">Reset</a>
                </div>
            </form>

            <%
                String sql;
                boolean hasSearch = (searchPNR != null && !searchPNR.trim().isEmpty());

                if (hasSearch) {
                    sql = "SELECT t.*, tr.train_number, tr.name AS train_name, tr.departure, tr.arrival " +
                          "FROM tickets t JOIN trains tr ON t.train_id = tr.id " +
                          "WHERE t.pnr_number = ? ORDER BY t.journey_date DESC";
                } else {
                    sql = "SELECT t.*, tr.train_number, tr.name AS train_name, tr.departure, tr.arrival " +
                          "FROM tickets t JOIN trains tr ON t.train_id = tr.id ORDER BY t.journey_date DESC";
                }

                try (Connection conn = DatabaseConnection.getConnection();
                     PreparedStatement stmt = conn.prepareStatement(sql)) {

                    if (hasSearch) {
                        stmt.setString(1, searchPNR.trim());
                    }

                    ResultSet rs = stmt.executeQuery();

                    if (!rs.isBeforeFirst()) {
            	%>
                        <div class="alert alert-warning text-center">
                            <%= hasSearch ? "No ticket found for PNR: " + searchPNR : "No tickets booked yet." %>
                        </div>
            	<%
                    } else {
            	%>
                        <div class="table-responsive">
                        	
                            <table class="table table-bordered table-striped align-middle">
                                <thead class="table-dark text-center">
                                    <tr>
                                        <th>PNR</th>
                                        <th>User Email</th>
                                        <th>Passenger</th>
                                        <th>Age</th>
                                        <th>Gender</th>
                                        <th>Seat</th>
                                        <th>Seat No</th>
                                        <th>Journey Date</th>
                                        <th>Train No</th>
                                        <th>Train Name</th>
                                        <th>From</th>
                                        <th>To</th>
                                        <th>Cancel</th>
                                    </tr>
                                </thead>
                                <tbody>
            		<%
                        while (rs.next()) {
            		%>
                            <tr class="text-center">
                                <td><%= rs.getString("pnr_number") %></td>
                                <td><%= rs.getString("user_email") %></td>
                                <td><%= rs.getString("passenger_name") %></td>
                                <td><%= rs.getInt("age") %></td>
                                <td><%= rs.getString("gender") %></td>
                                <td><%= rs.getString("seat") %></td>
                                <td><%= rs.getString("seat_number") %></td>
                                <td><%= rs.getDate("journey_date") %></td>
                                <td><%= rs.getString("train_number") %></td>
                                <td><%= rs.getString("train_name") %></td>
                                <td><%= rs.getString("departure") %></td>
                                <td><%= rs.getString("arrival") %></td>
                                <td>
                                	<a href="CancelTicketServlet?pnrNumber=<%= rs.getString("pnr_number") %>&trainId=<%= rs.getInt("train_id") %>&admin=true" 
                                	class="btn btn-danger btn-sm" onclick="return confirm('Are you sure you want to cancel this ticket?');">Cancel</a>
                                </td>
                            </tr>
            			<%
            			}
            			%>
                                </tbody>
                            </table>
                        </div>
            		<%
                    }
                } catch (Exception e) {
                    out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
                }
            %>
        </div>
    </div>
</body>
</html>
