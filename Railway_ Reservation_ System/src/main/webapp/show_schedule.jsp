<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%
    HttpSession sessionUser = request.getSession();
    sessionUser.setAttribute("redirectAfterLogin", "show_schedule.jsp");
    String userName = (String) sessionUser.getAttribute("userName");
    String userEmail = (String) sessionUser.getAttribute("userEmail");

    if(userEmail == null){
        response.sendRedirect("login.jsp");
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Train Schedule</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container my-4">
        <div class="d-flex justify-content-start mb-3">
            <a href="dashboard.jsp" class="btn btn-secondary">
                &larr; Back to Dashboard
            </a>
        </div>

        <div class="card shadow-sm p-4">
            <h2 class="text-center mb-4">Available Train Schedule</h2>            
            <div class="table-responsive">
                <table class="table table-bordered table-striped align-middle text-center">
                    <thead class="table-dark">
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Departure</th>
                            <th>Arrival</th>
                            <th>Route</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            Connection conn = db.DatabaseConnection.getConnection();
                            Statement stmt = conn.createStatement();
                            ResultSet rs = stmt.executeQuery("SELECT * FROM trains");
                            while (rs.next()) {
                        %>
                        <tr>
                            <td><%= rs.getInt("id") %></td>
                            <td><%= rs.getString("name") %></td>
                            <td><%= rs.getString("departure") %></td>
                            <td><%= rs.getString("arrival") %></td>
                            <td><%= rs.getString("route") %></td>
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
