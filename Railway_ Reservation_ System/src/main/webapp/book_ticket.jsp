<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>

<%
HttpSession sessionUser = request.getSession();
sessionUser.setAttribute("redirectAfterLogin", "book_ticket.jsp");
String userName = (String) sessionUser.getAttribute("userName");
String userEmail = (String) sessionUser.getAttribute("userEmail");

if(userEmail == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Book Ticket</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-4 mb-2">
    	<div class="">
            <a href="dashboard.jsp" class="btn btn-secondary mb-2">&larr; Back to Dashboard</a>
        </div>
        <div class="card">
            <div class="card-header text-center">
                Book a Train Ticket
            </div>
            <div class="card-body">
                <% 
                String successMessage = (String) sessionUser.getAttribute("successMessage");
                if (successMessage != null) { 
                    sessionUser.removeAttribute("successMessage"); 
                %>
                    <div class="alert alert-success text-center mb-4"> <%= successMessage %> </div>
                <% } %>

                <% 
                String errorMessage = (String) sessionUser.getAttribute("errorMessage");
                if (errorMessage != null) { 
                    sessionUser.removeAttribute("errorMessage"); 
                %>
                    <div class="alert alert-danger text-center mb-4"> <%= errorMessage %> </div>
                <% } %>

                <form action="BookTicketServlet" method="post">
                    <div class="mb-3">
                        <label for="train_id" class="form-label">Select Train</label>
                        <select name="train_id" class="form-select" required>
                            <option value="">Select Train</option>
                            <%
                                Connection conn = db.DatabaseConnection.getConnection();
                                Statement stmt = conn.createStatement();
                                ResultSet rs = stmt.executeQuery("SELECT * FROM trains");
                                while (rs.next()) {
                            %>
                                <option value="<%= rs.getInt("id") %>">
                                	<%= rs.getString("name") %> - <%= rs.getString("route") %>
                                </option>
                            <%
                                }
                                conn.close();
                            %>
                        </select>
                    </div>
                    
                    <div class="mt-3" id="trainDetails" style="display:none;">
					    <h5 class="text-primary">Train Details:</h5>
					    <p><strong>Name:</strong> <span id="trainName"></span></p>
					    <p><strong>Route:</strong> <span id="trainRoute"></span></p>
					    <p><strong>Fare:</strong> ₹<span id="trainFare"></span></p>
					    <p><strong>Seat Availability:</strong> <span id="trainSeats"></span></p>
					</div>
                    

                    <div class="mb-3">
                        <label for="email" class="form-label">Email</label>
                        <input type="email" name="email" class="form-control" value="<%= userEmail %>" readonly>
                    </div>

                    <div class="mb-3">
                        <label for="passenger_name" class="form-label">Passenger Name</label>
                        <input type="text" name="passenger_name" class="form-control" value="<%= userName %>" required>
                    </div>

                    <div class="mb-3">
                        <label for="age" class="form-label">Age</label>
                        <input type="number" name="age" class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label for="gender" class="form-label">Gender</label>
                        <select name="gender" class="form-select" required>
                            <option value="Male">Male</option>
                            <option value="Female">Female</option>
                            <option value="Child">Child</option>
                        </select>
                    </div>

                    <div class="mb-3">
                        <label for="seat" class="form-label">Seat Preference</label>
                        <select name="seat" class="form-select" required>
                            <option value="">Select Seat Preference</option>
                            <option value="Window Seat">Window Seat</option>
                            <option value="Aisle Seat">Aisle Seat</option>
                            <option value="Middle Seat">Middle Seat</option>
                            <option value="Upper Berth">Upper Berth</option>
                            <option value="Lower Berth">Lower Berth</option>
                            <option value="Side Lower">Side Lower</option>
                            <option value="Side Upper">Side Upper</option>
                            <option value="No Preference">No Preference</option>
                        </select>
                    </div>
                    
                    <div class="mb-3">
					    <label for="journey_date" class="form-label">Date</label>
					    <input type="date" name="journey_date" id="journey_date" class="form-control"/>
					</div>


                    <div class="text-center mt-4">
                        <button type="submit" class="btn btn-primary w-100">Book Ticket</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
<script>
    document.querySelector("select[name='train_id']").addEventListener("change", function () {
        var trainId = this.value;
        if (trainId) {
            fetch("GetTrainDetailsServlet?trainId=" + trainId)
                .then(response => response.json())
                .then(data => {
                    if (data.name) {
                        document.getElementById("trainName").textContent = data.name;
                        document.getElementById("trainRoute").textContent = data.route;
                        document.getElementById("trainFare").textContent = data.fare;
                        document.getElementById("trainSeats").textContent = data.seat_availability;
                        document.getElementById("trainDetails").style.display = "block";
                    } else {
                        document.getElementById("trainDetails").style.display = "none";
                    }
                });
        } else {
            document.getElementById("trainDetails").style.display = "none";
        }
    });
</script>
</html>
