<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    HttpSession sessionUser = request.getSession();
    sessionUser.setAttribute("redirectAfterLogin", "admin_view_trains.jsp");
    String adminEmail = (String) sessionUser.getAttribute("adminEmail");
    String adminName = (String) sessionUser.getAttribute("adminName");

    if(adminEmail == null){
        response.sendRedirect("login.jsp");
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Admin Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            background-color: #f8f9fa;
        }
        .card {
            border-radius: 1rem;
        }
        .list-group-item {
            font-size: 1rem;
        }
        .list-group-item i {
            margin-right: 8px;
        }
        @media (max-width: 576px) {
            .card {
                padding: 1.5rem !important;
            }
        }
    </style>
</head>
<body>
    <div class="container py-4">
        <div class="row justify-content-center">
            <div class="col-lg-6 col-md-8 col-sm-10">
                <div class="card shadow-sm p-4 text-center">
                    <h2><i class="bi bi-speedometer2"></i> Welcome, <%= adminName %>!</h2>
                    <p class="text-muted mb-4">Email: <%= adminEmail %></p>

                    <div class="list-group text-start">
                        <a href="admin_view_trains.jsp" class="list-group-item list-group-item-action">
                            <i class="bi bi-train-front"></i> View Trains
                        </a>
                        <a href="admin_add_train.jsp" class="list-group-item list-group-item-action">
                            <i class="bi bi-plus-circle"></i> Add Train Details
                        </a>
                        <a href="admin_view_booked_tickets.jsp" class="list-group-item list-group-item-action">
                            <i class="bi bi-ticket-perforated"></i> View Booked Train Seats
                        </a>
                        <a href="LogoutServlet" class="list-group-item list-group-item-action text-danger">
                            <i class="bi bi-box-arrow-right"></i> Logout
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
