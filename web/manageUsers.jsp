<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Users | UniGig+-</title>
    <link rel="stylesheet" href="css/dashboard.css">
</head>
<body>

<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    // BACKEND: Uncomment once LoginServlet sets userId and role in session
    /*
    String roleCheck = (String) session.getAttribute("role");
    if (session.getAttribute("userId") == null || !"admin".equalsIgnoreCase(roleCheck)) {
        response.sendRedirect("login.jsp");
        return;
    }
    */

    String roleFilter = request.getParameter("role");
    if (roleFilter == null) {
        roleFilter = "";
    }

    String keyword = request.getParameter("keyword");
    if (keyword == null) {
        keyword = "";
    }

    String successMsg = (String) request.getAttribute("successMsg");
    String errorMsg = (String) request.getAttribute("errorMsg");

    if (successMsg == null && "deleted".equals(request.getParameter("msg"))) {
        successMsg = "User account deleted successfully.";
    } else if (successMsg == null && "updated".equals(request.getParameter("msg"))) {
        successMsg = "User role updated successfully.";
    }
%>

    <div class="navbar">
        <a class="brand" href="adminDashboard.html">UniGig+-</a>
        <div class="nav-right">
            <a href="adminDashboard.html">Dashboard</a>
            <a href="manageUsers.jsp">Users</a>
            <a href="manageJobs.jsp">Jobs</a>
            <a href="managePayments.jsp">Payments</a>
            <a class="login-btn" href="LogoutServlet" onclick="return confirm('Are you sure you want to log out?');">Logout</a>
        </div>
    </div>

    <div class="container">

        <h1 class="section-title">Manage Users</h1>
        <p class="result-count">View registered student, employer, and admin accounts in UniGig+-.</p>

        <% if (successMsg != null && !successMsg.equals("")) { %>
            <div class="msg-success"><%= successMsg %></div>
        <% } %>

        <% if (errorMsg != null && !errorMsg.equals("")) { %>
            <div class="msg-error"><%= errorMsg %></div>
        <% } %>

        <div class="panel-box">
            <div class="panel-header">
                <h2>Registered Accounts</h2>
                <a class="btn btn-secondary btn-small" href="adminDashboard.html">Back to Dashboard</a>
            </div>

            <!-- Filter by Role & Keyword -->
            <form action="manageUsers.jsp" method="get" class="filter-bar">
                <label for="role">Role:</label>
                <select id="role" name="role">
                    <option value="">All Roles</option>
                    <option value="STUDENT" <%= roleFilter.equalsIgnoreCase("STUDENT") ? "selected" : "" %>>Student</option>
                    <option value="EMPLOYER" <%= roleFilter.equalsIgnoreCase("EMPLOYER") ? "selected" : "" %>>Employer</option>
                    <option value="ADMIN" <%= roleFilter.equalsIgnoreCase("ADMIN") ? "selected" : "" %>>Admin</option>
                </select>

                <label for="keyword">Search:</label>
                <input type="text" id="keyword" name="keyword" value="<%= keyword %>" placeholder="Name or email..." style="padding: 7px 10px; font-size: 14px; border: 1px solid #b8a3bc; border-radius: 4px; margin-right: 8px;">

                <button type="submit" class="btn btn-small">Filter</button>
                <a class="btn btn-secondary btn-small" href="manageUsers.jsp">Reset</a>
            </form>

            <table class="data-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Full Name</th>
                        <th>Email</th>
                        <th>Student No.</th>
                        <th>Phone No.</th>
                        <th>Role</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <%-- BACKEND: Replace sample rows with a loop from UserDAO.getAllUsers(roleFilter, keyword) --%>
                    <tr>
                        <td>#1</td>
                        <td>Aisyah Rahman</td>
                        <td>aisyah@student.uitm.edu.my</td>
                        <td>2024112233</td>
                        <td>012-3456789</td>
                        <td><span class="status-badge role-student">STUDENT</span></td>
                        <td class="table-actions">
                            <form action="AdminUserServlet" method="post" style="display: inline;" onsubmit="return confirmDeleteUser('Aisyah Rahman');">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="userID" value="1">
                                <button type="submit" class="btn btn-danger btn-small">Delete</button>
                            </form>
                        </td>
                    </tr>
                    <tr>
                        <td>#2</td>
                        <td>Student Affairs Dept</td>
                        <td>hep@uitm.edu.my</td>
                        <td>-</td>
                        <td>03-55442000</td>
                        <td><span class="status-badge role-employer">EMPLOYER</span></td>
                        <td class="table-actions">
                            <form action="AdminUserServlet" method="post" style="display: inline;" onsubmit="return confirmDeleteUser('Student Affairs Dept');">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="userID" value="2">
                                <button type="submit" class="btn btn-danger btn-small">Delete</button>
                            </form>
                        </td>
                    </tr>
                    <tr>
                        <td>#3</td>
                        <td>Hafiz Ismail</td>
                        <td>hafiz@student.uitm.edu.my</td>
                        <td>2024223344</td>
                        <td>017-9876543</td>
                        <td><span class="status-badge role-student">STUDENT</span></td>
                        <td class="table-actions">
                            <form action="AdminUserServlet" method="post" style="display: inline;" onsubmit="return confirmDeleteUser('Hafiz Ismail');">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="userID" value="3">
                                <button type="submit" class="btn btn-danger btn-small">Delete</button>
                            </form>
                        </td>
                    </tr>
                    <tr>
                        <td>#4</td>
                        <td>System Admin</td>
                        <td>admin@unigig.edu.my</td>
                        <td>-</td>
                        <td>03-55442099</td>
                        <td><span class="status-badge role-admin">ADMIN</span></td>
                        <td>Protected</td>
                    </tr>
                </tbody>
            </table>
        </div>

    </div>

    <div class="footer">
        &copy; 2026 UniGig+- | Campus Part-Time Job Platform
    </div>

    <script>
        function confirmDeleteUser(userName) {
            return confirm("Are you sure you want to delete account: " + userName + "?");
        }
    </script>

</body>
</html>