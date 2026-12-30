<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Approve Work Logs | UniGig+-</title>
    <link rel="stylesheet" href="css/dashboard.css">
</head>
<body>

<%
    // Prevent browser Back button from showing cached pages after logout
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    // BACKEND: Uncomment once LoginServlet sets userId and role in session
    /*
    String roleCheck = (String) session.getAttribute("role");
    if (session.getAttribute("userId") == null || !"employer".equalsIgnoreCase(roleCheck)) {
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

    if (successMsg == null && "approved".equals(request.getParameter("msg"))) {
        successMsg = "Work log approved and added to student earnings.";
    } else if (successMsg == null && "rejected".equals(request.getParameter("msg"))) {
        successMsg = "Work log marked as rejected.";
    }

    // BACKEND: Replace sample totals with calculations from WorkLogDAO
    int pendingLogs = 2;
    double pendingPayout = 90.00;
    double approvedHours = 4.0;
    double approvedPayout = 48.00;
%>

    <div class="navbar">
        <a class="brand" href="employerDashboard.jsp">UniGig+-</a>
        <div class="nav-right">
            <a href="employerDashboard.jsp">Dashboard</a>
            <a href="postJob.jsp">Post Job</a>
            <a href="manageApplicants.jsp">Applicants</a>
            <a href="approveWorkLogs.jsp">Work Logs</a>
            <a href="employerProfile.jsp">My Profile</a>
            <a class="login-btn" href="LogoutServlet" onclick="return confirm('Are you sure you want to log out?');">Logout</a>
        </div>
    </div>

    <div class="container">

        <h1 class="section-title">Approve Work Logs</h1>
        <p class="result-count">Verify hours submitted by approved students before confirming pay.</p>

        <!-- Work Log Summary Cards -->
        <div class="summary-row">
            <div class="stat-card">
                <p class="stat-number"><%= pendingLogs %></p>
                <p class="stat-label">Pending Logs</p>
            </div>
            <div class="stat-card">
                <p class="stat-number">RM <%= String.format("%.2f", pendingPayout) %></p>
                <p class="stat-label">Pending Pay</p>
            </div>
            <div class="stat-card">
                <p class="stat-number"><%= String.format("%.1f", approvedHours) %> hrs</p>
                <p class="stat-label">Approved Hours</p>
            </div>
            <div class="stat-card">
                <p class="stat-number">RM <%= String.format("%.2f", approvedPayout) %></p>
                <p class="stat-label">Approved Pay</p>
            </div>
        </div>

        <%
            if (successMsg != null && !successMsg.equals("")) {
        %>
            <div class="msg-success"><%= successMsg %></div>
        <%
            }
            if (errorMsg != null && !errorMsg.equals("")) {
        %>
            <div class="msg-error"><%= errorMsg %></div>
        <%
            }
        %>

        <div class="panel-box">
            <div class="panel-header">
                <h2>Submitted Hours</h2>
                <a class="btn btn-secondary btn-small" href="employerDashboard.jsp">Back to Dashboard</a>
            </div>

            <!-- Filter by Status -->
            <form action="approveWorkLogs.jsp" method="get" class="filter-bar">
                <label for="status">Filter by Status:</label>
                <select id="status" name="status">
                    <option value="">All Status</option>
                    <option value="Pending" <%= statusFilter.equals("Pending") ? "selected" : "" %>>Pending</option>
                    <option value="Approved" <%= statusFilter.equals("Approved") ? "selected" : "" %>>Approved</option>
                    <option value="Rejected" <%= statusFilter.equals("Rejected") ? "selected" : "" %>>Rejected</option>
                </select>
                <button type="submit" class="btn btn-small">Filter</button>
                <a class="btn btn-secondary btn-small" href="approveWorkLogs.jsp">Reset</a>
            </form>

            <table class="data-table">
                <thead>
                    <tr>
                        <th>Date</th>
                        <th>Job Title</th>
                        <th>Student Name</th>
                        <th>Hours</th>
                        <th>Pay Amount</th>
                        <th>Task Notes</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <%-- BACKEND: Replace sample rows with a loop from WorkLogDAO.getLogsByEmployer(userId, statusFilter) --%>
                    <tr>
                        <td>28 Dec 2026</td>
                        <td>Event Usher</td>
                        <td>Hafiz Ismail</td>
                        <td>4.0 hrs</td>
                        <td>RM 48.00</td>
                        <td>Morning registration counter</td>
                        <td><span class="status-badge status-pending">Pending</span></td>
                        <td class="table-actions">
                            <form action="ApproveWorkLogServlet" method="post" style="display: inline;" onsubmit="return confirmLogAction('approve');">
                                <input type="hidden" name="logId" value="201">
                                <input type="hidden" name="decision" value="Approved">
                                <button type="submit" class="btn btn-success btn-small">Approve</button>
                            </form>
                            <form action="ApproveWorkLogServlet" method="post" style="display: inline;" onsubmit="return confirmLogAction('reject');">
                                <input type="hidden" name="logId" value="201">
                                <input type="hidden" name="decision" value="Rejected">
                                <button type="submit" class="btn btn-danger btn-small">Reject</button>
                            </form>
                        </td>
                    </tr>
                    <tr>
                        <td>29 Dec 2026</td>
                        <td>Event Usher</td>
                        <td>Hafiz Ismail</td>
                        <td>3.5 hrs</td>
                        <td>RM 42.00</td>
                        <td>Afternoon hall seating duty</td>
                        <td><span class="status-badge status-pending">Pending</span></td>
                        <td class="table-actions">
                            <form action="ApproveWorkLogServlet" method="post" style="display: inline;" onsubmit="return confirmLogAction('approve');">
                                <input type="hidden" name="logId" value="202">
                                <input type="hidden" name="decision" value="Approved">
                                <button type="submit" class="btn btn-success btn-small">Approve</button>
                            </form>
                            <form action="ApproveWorkLogServlet" method="post" style="display: inline;" onsubmit="return confirmLogAction('reject');">
                                <input type="hidden" name="logId" value="202">
                                <input type="hidden" name="decision" value="Rejected">
                                <button type="submit" class="btn btn-danger btn-small">Reject</button>
                            </form>
                        </td>
                    </tr>
                    <tr>
                        <td>27 Dec 2026</td>
                        <td>Event Usher</td>
                        <td>Hafiz Ismail</td>
                        <td>4.0 hrs</td>
                        <td>RM 48.00</td>
                        <td>Briefing and banner setup</td>
                        <td><span class="status-badge status-approved">Approved</span></td>
                        <td>Completed</td>
                    </tr>
                </tbody>
            </table>
        </div>

    </div>

    <div class="footer">
        &copy; 2026 UniGig+- | Campus Part-Time Job Platform
    </div>

    <script>
        function confirmLogAction(actionText) {
            return confirm("Are you sure you want to " + actionText + " this work log?");
        }
    </script>

</body>
</html>