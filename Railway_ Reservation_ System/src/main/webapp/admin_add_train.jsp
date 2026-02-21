<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    HttpSession sessionUser = request.getSession();
    sessionUser.setAttribute("redirectAfterLogin", "admin_add_train.jsp");
    String adminName = (String) sessionUser.getAttribute("adminName");
    String adminEmail = (String) sessionUser.getAttribute("adminEmail");

    if(adminEmail == null){
        response.sendRedirect("login.jsp");
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add New Train</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        .card {
            border-radius: 1rem;
        }
        .form-label {
            font-weight: 500;
        }
        @media (max-width: 576px) {
            .form-label {
                font-size: 0.95rem;
            }
            .form-control {
                font-size: 0.9rem;
            }
        }
    </style>
</head>
<body class="bg-light">

    <div class="container py-4">
    	<div>
            <a href="admin_view_trains.jsp" class="btn btn-secondary mb-2">Back to Train List</a>
        </div>
        <div class="card shadow-sm p-4">

            <h2 class="text-center">Add New Train</h2>

            <% 
                String successMessage = (String) sessionUser.getAttribute("successMessage");
                if (successMessage != null) { 
                    sessionUser.removeAttribute("successMessage"); 
            %>
                <div class="alert alert-success text-center"><%= successMessage %></div>
            <% } %>

            <% 
                String errorMessage = (String) sessionUser.getAttribute("errorMessage");
                if (errorMessage != null) { 
                    sessionUser.removeAttribute("errorMessage"); 
            %>
                <div class="alert alert-danger text-center"><%= errorMessage %></div>
            <% } %>
            <form action="AddTrainServlet" method="post">
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label for="train_number" class="form-label">Train Number</label>
                        <input type="text" class="form-control" id="train_number" name="train_number" required>
                    </div>

                    <div class="col-md-6 mb-3">
                        <label for="name" class="form-label">Train Name</label>
                        <input type="text" class="form-control" id="name" name="name" required>
                    </div>

                    <div class="col-md-6 mb-3">
                        <label for="train_type" class="form-label">Train Type</label>
                        <input type="text" class="form-control" id="train_type" name="train_type" required>
                    </div>

                    <div class="col-md-6 mb-3">
                        <label for="departure" class="form-label">Departure Location</label>
                        <input type="text" class="form-control" id="departure" name="departure" required>
                    </div>

                    <div class="col-md-6 mb-3">
                        <label for="departure_time" class="form-label">Departure Time</label>
                        <input type="time" class="form-control" id="departure_time" name="departure_time" required>
                    </div>

                    <div class="col-md-6 mb-3">
                        <label for="arrival" class="form-label">Arrival Location</label>
                        <input type="text" class="form-control" id="arrival" name="arrival" required>
                    </div>

                    <div class="col-md-6 mb-3">
                        <label for="arrival_time" class="form-label">Arrival Time</label>
                        <input type="time" class="form-control" id="arrival_time" name="arrival_time" required>
                    </div>

                    <div class="col-md-6 mb-3">
                        <label for="duration" class="form-label">Duration</label>
                        <input type="text" class="form-control" id="duration" name="duration" required>
                    </div>

                    <div class="col-md-6 mb-3">
                        <label for="seat_availability" class="form-label">Seat Availability</label>
                        <input type="number" class="form-control" id="seat_availability" name="seat_availability" required>
                    </div>

                    <div class="col-md-6 mb-3">
                        <label for="fare" class="form-label">Fare (₹)</label>
                        <input type="number" class="form-control" id="fare" name="fare" step="0.01" required>
                    </div>

                    <div class="col-md-6 mb-3">
                        <label for="status" class="form-label">Status</label>
                        <select class="form-control" id="status" name="status" required>
                            <option value="Running">Running</option>
                            <option value="Delayed">Delayed</option>
                            <option value="Canceled">Canceled</option>
                        </select>
                    </div>

                    <div class="col-md-12 mb-3">
                        <label for="route" class="form-label">Route</label>
                        <textarea class="form-control" id="route" name="route" rows="3" required></textarea>
                    </div>
                </div>

                <div class="d-grid mt-3">
                    <button type="submit" class="btn btn-primary btn-lg">Add Train</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
