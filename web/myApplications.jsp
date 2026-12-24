<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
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
    // 1. Get logged-in student ID from session
    Integer userIdObj = (Integer) session.getAttribute("userId");

    // BACKEND: Uncomment these 4 lines once LoginServlet saves userId in session
    /*
    if (userIdObj == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    */

    int studentId = 0;
    if (userIdObj != null) {
        studentId = userIdObj.intValue();
    }
    // TESTING TIP: To preview real DB rows before LoginServlet is done,
    // temporarily change line above to: int studentId = 1;

    // 2. Read optional success or error messages from Servlets
    String successMsg = (String) request.getAttribute("successMsg");
    String errorMsg = (String) request.getAttribute("errorMsg");

    if (successMsg == null && "applied".equals(request.getParameter("msg"))) {
        successMsg = "Job application submitted successfully!";
    } else if (successMsg == null && "cancelled".equals(request.getParameter("msg"))) {
        successMsg = "Application cancelled successfully.";
    }

    // 3. Check if a Servlet already sent appList; otherwise load from DB via DAO
    List<Application> appList = (List<Application>) request.getAttribute("appList");
    String dbError = "";

    if (appList == null) {
        if (studentId > 0) {
            try {
                ApplicationDAO appDAO = new ApplicationDAO();
                appList = appDAO.getApplicationsByStudent(studentId);
            } catch (Exception e) {
                dbError = "Unable to load your applications from the database right now.";
            }
        } else {
            dbError = "Please log in as a student to view your applications.";
        }
    }

    int totalApps = 0;
    if (appList != null) {
        totalApps = appList.size();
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

    <div class="container">

        <h1 class="section-title">My Job Applications</h1>
        <p class="result-count">Total: <%= totalApps %> application(s) found</p>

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

            <%
                if (!dbError.equals("")) {
            %>
                <div class="no-results" style="display: block;">
                    <%= dbError %>
                </div>
            <%
                } else if (appList != null && !appList.isEmpty()) {
            %>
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
                        <%
                            for (int i = 0; i < appList.size(); i++) {
                                Application app = appList.get(i);

                                String jobTitle = app.getJobTitle();
                                if (jobTitle == null || jobTitle.equals("")) {
                                    jobTitle = "Campus Job";
                                }

                                String employerName = app.getEmployerName();
                                if (employerName == null || employerName.equals("")) {
                                    employerName = "Campus Employer";
                                }

                                String applyDate = app.getApplyDate();
                                if (applyDate == null || applyDate.equals("")) {
                                    applyDate = "-";
                                }

                                String status = app.getStatus();
                                if (status == null || status.trim().equals("")) {
                                    status = "Pending";
                                }

                                String badgeClass = "status-pending";
                                if (status.equalsIgnoreCase("Approved")) {
                                    badgeClass = "status-approved";
                                } else if (status.equalsIgnoreCase("Rejected") || status.equalsIgnoreCase("Cancelled")) {
                                    badgeClass = "status-rejected";
                                }
                        %>
                            <tr>
                                <td>#<%= app.getApplicationId() %></td>
                                <td><%= jobTitle %></td>
                                <td><%= employerName %></td>
                                <td>RM <%= String.format("%.2f", app.getHourlyRate()) %>/hr</td>
                                <td><%= applyDate %></td>
                                <td><span class="status-badge <%= badgeClass %>"><%= status %></span></td>
                                <td>
                                    <%
                                        if (status.equalsIgnoreCase("Approved")) {
                                    %>
                                        <a class="btn btn-small" href="workLog.jsp?jobId=<%= app.getJobId() %>">Log Hours</a>
                                    <%
                                        } else if (status.equalsIgnoreCase("Pending")) {
                                    %>
                                        <a class="btn btn-secondary btn-small" href="jobDetails.jsp?id=<%= app.getJobId() %>">View</a>
                                        <form action="CancelApplicationServlet" method="post" style="display: inline;" onsubmit="return confirmCancel();">
                                            <input type="hidden" name="applicationId" value="<%= app.getApplicationId() %>">
                                            <button type="submit" class="btn btn-danger btn-small">Cancel</button>
                                        </form>
                                    <%
                                        } else {
                                    %>
                                        <a class="btn btn-secondary btn-small" href="jobDetails.jsp?id=<%= app.getJobId() %>">View</a>
                                    <%
                                        }
                                    %>
                                </td>
                            </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            <%
                } else {
            %>
                <div class="no-results" style="display: block;">
                    You have not applied for any campus jobs yet. Click <b>Apply for Another Job</b> to get started.
                </div>
            <%
                }
            %>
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