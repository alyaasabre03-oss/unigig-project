<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Jobs | UniGig+-</title>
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

    String statusFilter = request.getParameter("status");
    if (statusFilter == null) {
        statusFilter = "";
    }

    String successMsg = (String) request.getAttribute("successMsg");
    String errorMsg = (String) request.getAttribute("errorMsg");

    if (successMsg == null && "deleted".equals(request.getParameter("msg"))) {
        successMsg = "Job listing deleted successfully.";
    } else if (successMsg == null && "closed".equals(request.getParameter("msg"))) {
        successMsg = "Job listing marked as CLOSED.";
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

        <h1 class="section-title">Manage Job Postings</h1>
        <p class="result-count">Monitor campus jobs, close inactive listings, and delete expired postings.</p>

        <% if (successMsg != null && !successMsg.equals("")) { %>
            <div class="msg-success"><%= successMsg %></div>
        <% } %>

        <% if (errorMsg != null && !errorMsg.equals("")) { %>
            <div class="msg-error"><%= errorMsg %></div>
        <% } %>

        <div class="panel-box">
            <div class="panel-header">
                <h2>All Job Listings</h2>
                <a class="btn btn-secondary btn-small" href="adminDashboard.html">Back to Dashboard</a>
            </div>

            <!-- Filter by Job Status -->
            <form action="manageJobs.jsp" method="get" class="filter-bar">
                <label for="status">Filter by Status:</label>
                <select id="status" name="status">
                    <option value="">All Status</option>
                    <option value="ACTIVE" <%= statusFilter.equalsIgnoreCase("ACTIVE") ? "selected" : "" %>>ACTIVE</option>
                    <option value="CLOSED" <%= statusFilter.equalsIgnoreCase("CLOSED") ? "selected" : "" %>>CLOSED</option>
                    <option value="EXPIRED" <%= statusFilter.equalsIgnoreCase("EXPIRED") ? "selected" : "" %>>EXPIRED</option>
                </select>
                <button type="submit" class="btn btn-small">Filter</button>
                <a class="btn btn-secondary btn-small" href="manageJobs.jsp">Reset</a>
            </form>

            <table class="data-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Job Title</th>
                        <th>Location</th>
                        <th>Skill</th>
                        <th>Rate</th>
                        <th>Work Dates</th>
                        <th>Deadline</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <%-- BACKEND: Replace sample rows with JobDAO.getAllJobs() (Delete calls existing JobDAO.deleteJob(int)) --%>
                    <tr>
                        <td>#1</td>
                        <td>Event Usher</td>
                        <td>Main Hall</td>
                        <td>Events</td>
                        <td>RM 12.00/hr</td>
                        <td>28 Dec 2026 - 05 Jan 2027</td>
                        <td>27 Dec 2026</td>
                        <td><span class="status-badge status-active">ACTIVE</span></td>
                        <td class="table-actions">
                            <a class="btn btn-secondary btn-small" href="jobDetails.jsp?id=1">View</a>
                            <form action="AdminJobServlet" method="post" style="display: inline;" onsubmit="return confirmJobAction('close');">
                                <input type="hidden" name="action" value="close">
                                <input type="hidden" name="jobID" value="1">
                                <button type="submit" class="btn btn-small">Close</button>
                            </form>
                            <form action="AdminJobServlet" method="post" style="display: inline;" onsubmit="return confirmJobAction('delete');">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="jobID" value="1">
                                <button type="submit" class="btn btn-danger btn-small">Delete</button>
                            </form>
                        </td>
                    </tr>
                    <tr>
                        <td>#2</td>
                        <td>Open Day Crew</td>
                        <td>Faculty Foyer</td>
                        <td>Events</td>
                        <td>RM 11.00/hr</td>
                        <td>09 Jan 2027 - 10 Jan 2027</td>
                        <td>06 Jan 2027</td>
                        <td><span class="status-badge status-active">ACTIVE</span></td>
                        <td class="table-actions">
                            <a class="btn btn-secondary btn-small" href="jobDetails.jsp?id=2">View</a>
                            <form action="AdminJobServlet" method="post" style="display: inline;" onsubmit="return confirmJobAction('close');">
                                <input type="hidden" name="action" value="close">
                                <input type="hidden" name="jobID" value="2">
                                <button type="submit" class="btn btn-small">Close</button>
                            </form>
                            <form action="AdminJobServlet" method="post" style="display: inline;" onsubmit="return confirmJobAction('delete');">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="jobID" value="2">
                                <button type="submit" class="btn btn-danger btn-small">Delete</button>
                            </form>
                        </td>
                    </tr>
                    <tr>
                        <td>#3</td>
                        <td>Registration Helper</td>
                        <td>Student Center</td>
                        <td>Admin</td>
                        <td>RM 10.00/hr</td>
                        <td>10 Dec 2026 - 12 Dec 2026</td>
                        <td>08 Dec 2026</td>
                        <td><span class="status-badge status-expired">EXPIRED</span></td>
                        <td class="table-actions">
                            <form action="AdminJobServlet" method="post" style="display: inline;" onsubmit="return confirmJobAction('delete');">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="jobID" value="3">
                                <button type="submit" class="btn btn-danger btn-small">Delete</button>
                            </form>
                        </td>
                    </tr>
                    <tr>
                        <td>#4</td>
                        <td>Library Shelving Assistant</td>
                        <td>Main Library</td>
                        <td>Library</td>
                        <td>RM 10.50/hr</td>
                        <td>01 Dec 2026 - 15 Dec 2026</td>
                        <td>28 Nov 2026</td>
                        <td><span class="status-badge status-closed">CLOSED</span></td>
                        <td class="table-actions">
                            <form action="AdminJobServlet" method="post" style="display: inline;" onsubmit="return confirmJobAction('delete');">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="jobID" value="4">
                                <button type="submit" class="btn btn-danger btn-small">Delete</button>
                            </form>
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>

    </div>

    <div class="footer">
        &copy; 2026 UniGig+- | Campus Part-Time Job Platform
    </div>

    <script>
        function confirmJobAction(actionName) {
            if (actionName === "delete") {
                return confirm("Permanently delete this job listing?");
            }
            return confirm("Mark this job listing as CLOSED?");
        }
    </script>

</body>
</html>