<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="com.UniGig.model.Application"%>
<%@page import="dao.ApplicationDAO"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Applications | UniGig+-</title>
    <link rel="stylesheet" href="css/dashboard.css">
</head>
<body>

<%
    // Prevent cached page from showing after logout
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    // 1. Get logged-in student ID from session (match LoginServlet key: "userId" vs "userID")
    Integer userIdObj = (Integer) session.getAttribute("userId");

    // Uncomment once LoginServlet saves userId in session
    /*
    if (userIdObj == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    */

    int studentId = (userIdObj != null) ? userIdObj.intValue() : 0;
    // TESTING TIP: To preview real siswaGigs rows before LoginServlet is done,
    // temporarily change the line above to: int studentId = 1;

    // 2. Read optional success or error messages from Servlets
    String successMsg = (String) request.getAttribute("successMsg");
    String errorMsg = (String) request.getAttribute("errorMsg");

    if (successMsg == null && "applied".equals(request.getParameter("msg"))) {
        successMsg = "Job application submitted successfully!";
    } else if (successMsg == null && "cancelled".equals(request.getParameter("msg"))) {
        successMsg = "Application cancelled successfully.";
    }

    // 3. Load student's applications from siswaGigs via ApplicationDAO.getAppByStudent()
    List<Application> appList = (List<Application>) request.getAttribute("appList");
    String dbError = "";

    if (appList == null) {
        if (studentId > 0) {
            try {
                ApplicationDAO appDAO = new ApplicationDAO();
                appList = appDAO.getAppByStudent(studentId);
            } catch (Exception e) {
                e.printStackTrace();
                dbError = "Unable to load your applications from the database right now.";
            }
        } else {
            dbError = "Please log in as a student to view your applications.";
        }
    }

    int totalApps = (appList != null) ? appList.size() : 0;
    SimpleDateFormat dateFmt = new SimpleDateFormat("dd MMM yyyy");
%>

    <div class="navbar">
        <a class="brand" href="studentDashboard.jsp">UniGig+-</a>
        <div class="nav-right">
            <a href="studentDashboard.jsp">Dashboard</a>
            <a href="studentJoblist.jsp">Job List</a>
            <a href="myApplications.jsp">My Applications</a>
            <a href="workLog.jsp">Work Log</a>
            <a href="employerProfile.jsp">My Profile</a>
            <a class="login-btn" href="LogoutServlet" onclick="return confirm('Are you sure you want to log out?');">Logout</a>
        </div>
    </div>

    <div class="container">

        <h1 class="section-title">My Job Applications</h1>
        <p class="result-count">Total: <%= totalApps %> application(s) found</p>

        <% if (successMsg != null && !successMsg.equals("")) { %>
            <div class="msg-success"><%= successMsg %></div>
        <% } %>

        <% if (errorMsg != null && !errorMsg.equals("")) { %>
            <div class="msg-error"><%= errorMsg %></div>
        <% } %>

        <div class="panel-box">
            <div class="panel-header">
                <h2>Application History</h2>
                <a class="btn btn-small" href="studentJoblist.jsp">Apply for Another Job</a>
            </div>

            <% if (!dbError.equals("")) { %>
                <div class="no-results" style="display: block;">
                    <%= dbError %>
                </div>
            <% } else if (appList != null && !appList.isEmpty()) { %>
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>App ID</th>
                            <th>Job ID</th>
                            <th>Date Applied</th>
                            <th>Hours Worked</th>
                            <th>Verification</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            for (int i = 0; i < appList.size(); i++) {
                                Application app = appList.get(i);

                                int appID = app.getAppID();
                                int jobID = app.getJobID();
                                String applyDate = (app.getAppDate() != null) ? dateFmt.format(app.getAppDate()) : "-";
                                double hoursWorked = app.getHoursWorked();

                                String status = app.getAppStatus();
                                if (status == null || status.trim().equals("")) {
                                    status = "Pending";
                                } else {
                                    status = status.trim();
                                }

                                String badgeClass = "status-pending";
                                if (status.equalsIgnoreCase("Hired") || status.equalsIgnoreCase("Approved")) {
                                    badgeClass = "status-approved";
                                } else if (status.equalsIgnoreCase("Rejected") || status.equalsIgnoreCase("Cancelled")) {
                                    badgeClass = "status-rejected";
                                }

                                String verification = app.getVerificationStatus();
                                boolean hasVerification = (verification != null && !verification.trim().equals(""));
                                String verifyClass = "status-pending";
                                if (hasVerification) {
                                    verification = verification.trim();
                                    if (verification.equalsIgnoreCase("Verified") || verification.equalsIgnoreCase("Approved")) {
                                        verifyClass = "status-approved";
                                    } else if (verification.equalsIgnoreCase("Rejected")) {
                                        verifyClass = "status-rejected";
                                    }
                                }
                        %>
                            <tr>
                                <td>#<%= appID %></td>
                                <td>#<%= jobID %></td>
                                <td><%= applyDate %></td>
                                <td><%= String.format("%.1f", hoursWorked) %> hrs</td>
                                <td>
                                    <% if (hasVerification) { %>
                                        <span class="status-badge <%= verifyClass %>"><%= verification %></span>
                                    <% } else { %>
                                        -
                                    <% } %>
                                </td>
                                <td><span class="status-badge <%= badgeClass %>"><%= status %></span></td>
                                <td>
                                    <% if (status.equalsIgnoreCase("Hired") || status.equalsIgnoreCase("Approved")) { %>
                                        <a class="btn btn-small" href="workLog.jsp?appId=<%= appID %>&amp;jobId=<%= jobID %>">Log Hours</a>
                                    <% } else if (status.equalsIgnoreCase("Pending")) { %>
                                        <a class="btn btn-secondary btn-small" href="jobDetails.jsp?id=<%= jobID %>">View</a>
                                        <form action="CancelApplicationServlet" method="post" style="display: inline;" onsubmit="return confirmCancel();">
                                            <input type="hidden" name="applicationId" value="<%= appID %>">
                                            <button type="submit" class="btn btn-danger btn-small">Cancel</button>
                                        </form>
                                    <% } else { %>
                                        <a class="btn btn-secondary btn-small" href="jobDetails.jsp?id=<%= jobID %>">View</a>
                                    <% } %>
                                </td>
                            </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            <% } else { %>
                <div class="no-results" style="display: block;">
                    You have not applied for any campus jobs yet. Click <b>Apply for Another Job</b> to get started.
                </div>
            <% } %>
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