<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Applicants | UniGig+-</title>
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

    String selectedJobId = request.getParameter("jobId");
    if (selectedJobId == null) {
        selectedJobId = "";
    }

    String successMsg = (String) request.getAttribute("successMsg");
    String errorMsg = (String) request.getAttribute("errorMsg");

    if (successMsg == null && "approved".equals(request.getParameter("msg"))) {
        successMsg = "Student application approved!";
    } else if (successMsg == null && "rejected".equals(request.getParameter("msg"))) {
        successMsg = "Student application rejected.";
    }
%>

    <div class="navbar">
        <a class="brand" href="employerDashboard.jsp">UniGig+-</a>
        <div class="nav-right">
            <a href="employerDashboard.jsp">Dashboard</a>
            <a href="postJob.jsp">Post Job</a>
            <a href="manageApplicants.jsp">Applicants</a>
            <a href="approveWorkLogs.jsp">Work Logs</a>
            <a href="myProfile.jsp">My Profile</a>
            <a class="login-btn" href="LogoutServlet" onclick="return confirm('Are you sure you want to log out?');">Logout</a>
        </div>
    </div>

    <div class="container">

        <h1 class="section-title">Manage Applicants</h1>
        <p class="result-count">Review students who applied to your campus jobs and approve or reject applications.</p>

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
                <h2>Student Applications</h2>
                <a class="btn btn-secondary btn-small" href="employerDashboard.jsp">Back to Dashboard</a>
            </div>

            <!-- Filter by Job -->
            <form action="manageApplicants.jsp" method="get" class="filter-bar">
                <label for="jobId">Filter by Job:</label>
                <select id="jobId" name="jobId">
                    <option value="">All My Jobs</option>
                    <%-- BACKEND: Populate dropdown using JobDAO.getJobsByEmployer(userId) --%>
                    <option value="1" <%= selectedJobId.equals("1") ? "selected" : "" %>>Event Usher</option>
                    <option value="2" <%= selectedJobId.equals("2") ? "selected" : "" %>>Open Day Crew</option>
                    <option value="3" <%= selectedJobId.equals("3") ? "selected" : "" %>>Registration Helper</option>
                </select>
                <button type="submit" class="btn btn-small">Filter</button>
                <a class="btn btn-secondary btn-small" href="manageApplicants.jsp">Reset</a>
            </form>

            <table class="data-table">
                <thead>
                    <tr>
                        <th>App ID</th>
                        <th>Job Title</th>
                        <th>Student Name</th>
                        <th>Student No.</th>
                        <th>Contact</th>
                        <th>Date Applied</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <%-- BACKEND: Replace sample rows with a loop from ApplicationDAO.getApplicantsByEmployer(userId, selectedJobId) --%>
                    <tr>
                        <td>#101</td>
                        <td>Event Usher</td>
                        <td>Aisyah Rahman</td>
                        <td>2024112233</td>
                        <td>012-3456789<br>aisyah@student.uitm.edu.my</td>
                        <td>26 Dec 2026</td>
                        <td><span class="status-badge status-pending">Pending</span></td>
                        <td class="table-actions">
                            <form action="UpdateApplicationServlet" method="post" style="display: inline;" onsubmit="return confirmAction('approve');">
                                <input type="hidden" name="applicationId" value="101">
                                <input type="hidden" name="decision" value="Approved">
                                <button type="submit" class="btn btn-success btn-small">Approve</button>
                            </form>
                            <form action="UpdateApplicationServlet" method="post" style="display: inline;" onsubmit="return confirmAction('reject');">
                                <input type="hidden" name="applicationId" value="101">
                                <input type="hidden" name="decision" value="Rejected">
                                <button type="submit" class="btn btn-danger btn-small">Reject</button>
                            </form>
                        </td>
                    </tr>
                    <tr>
                        <td>#102</td>
                        <td>Event Usher</td>
                        <td>Hafiz Ismail</td>
                        <td>2024223344</td>
                        <td>017-9876543<br>hafiz@student.uitm.edu.my</td>
                        <td>25 Dec 2026</td>
                        <td><span class="status-badge status-approved">Approved</span></td>
                        <td class="table-actions">
                            <a class="btn btn-secondary btn-small" href="approveWorkLogs.jsp">Work Logs</a>
                        </td>
                    </tr>
                    <tr>
                        <td>#103</td>
                        <td>Open Day Crew</td>
                        <td>Nadia Yusof</td>
                        <td>2024334455</td>
                        <td>019-2233445<br>nadia@student.uitm.edu.my</td>
                        <td>27 Dec 2026</td>
                        <td><span class="status-badge status-pending">Pending</span></td>
                        <td class="table-actions">
                            <form action="UpdateApplicationServlet" method="post" style="display: inline;" onsubmit="return confirmAction('approve');">
                                <input type="hidden" name="applicationId" value="103">
                                <input type="hidden" name="decision" value="Approved">
                                <button type="submit" class="btn btn-success btn-small">Approve</button>
                            </form>
                            <form action="UpdateApplicationServlet" method="post" style="display: inline;" onsubmit="return confirmAction('reject');">
                                <input type="hidden" name="applicationId" value="103">
                                <input type="hidden" name="decision" value="Rejected">
                                <button type="submit" class="btn btn-danger btn-small">Reject</button>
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
        function confirmAction(actionText) {
            return confirm("Are you sure you want to " + actionText + " this student application?");
        }
    </script>

</body>
</html>