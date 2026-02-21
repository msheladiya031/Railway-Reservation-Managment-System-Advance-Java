<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    HttpSession sessionUser = request.getSession();
	sessionUser.setAttribute("redirectAfterLogin", "dashboard.jsp");
    String userName = (String) sessionUser.getAttribute("userName");
    String userEmail = (String) sessionUser.getAttribute("userEmail");

    if(userEmail == null){
        response.sendRedirect("login.jsp");
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>
    <!-- Bootstrap CSS -->
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container my-4">
        <div class="row justify-content-center">
            <div class="col-lg-8 col-md-10 col-sm-12">
                <div class="card shadow-sm p-4 text-center">
                    <h2 class="mb-3"><i class="bi bi-speedometer2"></i>Welcome, <%= userName %>!</h2>
                    <p class="text-muted">Email: <%= userEmail %></p>

                    <div class="list-group mt-4 text-start">
                        <a href="show_schedule.jsp" class="list-group-item list-group-item-action d-flex align-items-center">
                            <i class="bi bi-clock-history me-2"></i> View Train Schedule
                        </a>
                        <a href="book_ticket.jsp" class="list-group-item list-group-item-action d-flex align-items-center">
                            <i class="bi bi-ticket-perforated me-2"></i> Book Ticket
                        </a>
                        <a href="show_tickets.jsp" class="list-group-item list-group-item-action d-flex align-items-center">
                            <i class="bi bi-list-check me-2"></i> View Booked Tickets
                        </a>
                    </div>

                    <div class="d-grid gap-2 d-md-flex justify-content-md-center mt-4">
                        <a href="pnr_status.jsp" class="btn btn-outline-primary me-md-2">
                            <i class="bi bi-search me-1"></i>Check PNR Status
                        </a>
                        <a href="LogoutServlet" class="btn btn-danger">
                            <i class="bi bi-box-arrow-right me-1"></i>Logout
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
