<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Dashboard | UniGig+-</title>
    <link rel="stylesheet" href="css/dashboard.css">
</head>
<body>

<%
    // BACKEND: Uncomment this block once LoginServlet saves userId in session
    /*
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    */

    String successMsg = (String) request.getAttribute("successMsg");
    String errorMsg = (String) request.getAttribute("errorMsg");

    if (successMsg == null && "applied".equals(request.getParameter("msg"))) {
        successMsg = "Job application submitted successfully!";
    } else if (successMsg == null && "cancelled".equals(request.getParameter("msg"))) {
        successMsg = "Application cancelled successfully.";
    }
%>
    <div class="navbar">
        <a class="brand" href="studentDashboard.jsp">UniGig+-</a>
        <div class="nav-right">
            <a href="studentDashboard.jsp">Dashboard</a>
            <a href="index.jsp">Job List</a>
            <a href="myApplications.jsp">My Applications</a>
            <a href="workLog.jsp">Work Log</a>
            <a href="myProfile.jsp">My Profile</a>
            <a class="login-btn" href="LogoutServlet" onclick="return confirm('Are you sure you want to log out?');">Logout</a>
        </div>
    </div>
    
    <div class="container">

        <h1 class="section-title">My Job Applications</h1>
        <p class="result-count">Review every campus job you have applied for and check its status.</p>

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
                <h2>Application History</h2>
                <a class="btn btn-small" href="index.jsp">Apply for Another Job</a>
            </div>

            <table class="data-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Job Title</th>
                        <th>Employer</th>
                        <th>Rate</th>
                        <th>Date Applied</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <%-- BACKEND: Replace sample rows with a loop from ApplicationDAO.getByStudentId(userId) --%>
                    <tr>
                        <td>#101</td>
                        <td>Event Usher</td>
                        <td>Student Affairs Dept</td>
                        <td>RM 12/hr</td>
                        <td>01 Dec 2026</td>
                        <td><span class="status-badge status-approved">Approved</span></td>
                        <td>
                            <a class="btn btn-small" href="workLog.jsp">Log Hours</a>
                        </td>
                    </tr>
                    <tr>
                        <td>#102</td>
                        <td>Library Shelving Assistant</td>
                        <td>University Library</td>
                        <td>RM 10/hr</td>
                        <td>03 Dec 2026</td>
                        <td><span class="status-badge status-pending">Pending</span></td>
                        <td>
                            <a class="btn btn-secondary btn-small" href="jobDetails.jsp?id=2">View</a>
                            <!-- BACKEND: replace "CancelApplicationServlet" with your Servlet URL -->
                            <form action="CancelApplicationServlet" method="post" style="display: inline;" onsubmit="return confirmCancel();">
                                <input type="hidden" name="applicationId" value="102">
                                <button type="submit" class="btn btn-danger btn-small">Cancel</button>
                            </form>
                        </td>
                    </tr>
                    <tr>
                        <td>#103</td>
                        <td>Data Entry Clerk</td>
                        <td>Registrar Office</td>
                        <td>RM 14/hr</td>
                        <td>28 Nov 2026</td>
                        <td><span class="status-badge status-rejected">Rejected</span></td>
                        <td>
                            <a class="btn btn-secondary btn-small" href="jobDetails.jsp?id=3">View</a>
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
        function confirmCancel() {
            return confirm("Are you sure you want to cancel this application?");
        }
    </script>

</body>
</html>

