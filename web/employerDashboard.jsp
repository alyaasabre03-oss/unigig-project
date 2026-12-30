<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employer Dashboard | UniGig+-</title>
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

    String employerName = (String) session.getAttribute("userName");
    if (employerName == null || employerName.equals("")) {
        employerName = "Employer";
    }

    String successMsg = (String) request.getAttribute("successMsg");
    String errorMsg = (String) request.getAttribute("errorMsg");

    if (successMsg == null && "posted".equals(request.getParameter("msg"))) {
        successMsg = "New job posted successfully!";
    } else if (successMsg == null && "updated".equals(request.getParameter("msg"))) {
        successMsg = "Job details updated successfully!";
    } else if (successMsg == null && "closed".equals(request.getParameter("msg"))) {
        successMsg = "Job listing has been closed.";
    } else if (successMsg == null && "deleted".equals(request.getParameter("msg"))) {
        successMsg = "Job listing deleted successfully.";
    }

    // BACKEND: Replace sample totals with counts from JobDAO / ApplicationDAO / WorkLogDAO
    int activeJobs = 2;
    int totalApplicants = 3;
    int pendingApplicants = 2;
    int pendingWorkLogs = 2;
%>

    <!-- Employer Top Navigation Bar -->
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

    <!-- Main Content -->
    <div class="container">

        <!-- Welcome Banner -->
        <div class="welcome-box">
            <div class="welcome-text">
                <h1>Welcome back, <%= employerName %>!</h1>
                <p>Manage your campus job listings, review student applicants, and approve working hours.</p>
            </div>
            <div class="welcome-action">
                <a class="btn" href="postJob.jsp">+ Post New Job</a>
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

        <!-- Summary Stat Cards -->
        <div class="summary-row">
            <div class="stat-card">
                <p class="stat-number"><%= activeJobs %></p>
                <p class="stat-label">Active Jobs</p>
            </div>
            <div class="stat-card">
                <p class="stat-number"><%= totalApplicants %></p>
                <p class="stat-label">Total Applicants</p>
            </div>
            <div class="stat-card">
                <p class="stat-number"><%= pendingApplicants %></p>
                <p class="stat-label">Pending Review</p>
            </div>
            <div class="stat-card">
                <p class="stat-number"><%= pendingWorkLogs %></p>
                <p class="stat-label">Pending Work Logs</p>
            </div>
        </div>

        <!-- My Posted Jobs Table -->
        <div class="panel-box">
            <div class="panel-header">
                <h2>My Posted Jobs</h2>
                <a class="btn btn-small" href="postJob.jsp">+ Post Job</a>
            </div>

            <table class="data-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Job Title</th>
                        <th>Location</th>
                        <th>Rate</th>
                        <th>Dates</th>
                        <th>Applicants</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <%-- BACKEND: Replace sample rows with a loop from JobDAO.getJobsByEmployer(userId) --%>
                    <tr>
                        <td>#1</td>
                        <td>Event Usher</td>
                        <td>Main Hall</td>
                        <td>RM 12.00/hr</td>
                        <td>28 Dec 2026 - 05 Jan 2027</td>
                        <td>2</td>
                        <td><span class="status-badge status-active">Active</span></td>
                        <td class="table-actions">
                            <a class="btn btn-small" href="manageApplicants.jsp?jobId=1">Applicants</a>
                            <a class="btn btn-secondary btn-small" href="postJob.jsp?editId=1">Edit</a>
                            <form action="ManageJobServlet" method="post" style="display: inline;" onsubmit="return confirmCloseJob();">
                                <input type="hidden" name="action" value="close">
                                <input type="hidden" name="jobId" value="1">
                                <button type="submit" class="btn btn-danger btn-small">Close</button>
                            </form>
                        </td>
                    </tr>
                    <tr>
                        <td>#2</td>
                        <td>Open Day Crew</td>
                        <td>Faculty Foyer</td>
                        <td>RM 11.00/hr</td>
                        <td>09 Jan 2027 - 10 Jan 2027</td>
                        <td>1</td>
                        <td><span class="status-badge status-active">Active</span></td>
                        <td class="table-actions">
                            <a class="btn btn-small" href="manageApplicants.jsp?jobId=2">Applicants</a>
                            <a class="btn btn-secondary btn-small" href="postJob.jsp?editId=2">Edit</a>
                            <form action="ManageJobServlet" method="post" style="display: inline;" onsubmit="return confirmCloseJob();">
                                <input type="hidden" name="action" value="close">
                                <input type="hidden" name="jobId" value="2">
                                <button type="submit" class="btn btn-danger btn-small">Close</button>
                            </form>
                        </td>
                    </tr>
                    <tr>
                        <td>#3</td>
                        <td>Registration Helper</td>
                        <td>Student Center</td>
                        <td>RM 10.00/hr</td>
                        <td>10 Dec 2026 - 12 Dec 2026</td>
                        <td>0</td>
                        <td><span class="status-badge status-closed">Closed</span></td>
                        <td class="table-actions">
                            <a class="btn btn-secondary btn-small" href="manageApplicants.jsp?jobId=3">Applicants</a>
                            <form action="ManageJobServlet" method="post" style="display: inline;" onsubmit="return confirmDeleteJob();">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="jobId" value="3">
                                <button type="submit" class="btn btn-danger btn-small">Delete</button>
                            </form>
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>

        <!-- Quick Actions -->
        <div class="panel-box">
            <div class="panel-header">
                <h2>Quick Actions</h2>
            </div>
            <a class="btn" href="postJob.jsp">Post a New Job</a>
            <a class="btn btn-secondary" href="manageApplicants.jsp">Review Applicants</a>
            <a class="btn btn-secondary" href="approveWorkLogs.jsp">Approve Work Logs</a>
        </div>

    </div>

    <!-- Footer -->
    <div class="footer">
        &copy; 2026 UniGig+- | Campus Part-Time Job Platform
    </div>

    <script>
        function confirmCloseJob() {
            return confirm("Close this job listing? Students will no longer be able to apply.");
        }

        function confirmDeleteJob() {
            return confirm("Are you sure you want to permanently delete this job listing?");
        }
    </script>

</body>
</html>