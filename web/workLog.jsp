<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Work Log &amp; Earnings | UniGig+-</title>
    <link rel="stylesheet" href="css/dashboard.css">
</head>
<body>

<%
    // BACKEND: Uncomment once LoginServlet sets userId in session
    /*
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    */

    String successMsg = (String) request.getAttribute("successMsg");
    String errorMsg = (String) request.getAttribute("errorMsg");

    if (successMsg == null && "submitted".equals(request.getParameter("msg"))) {
        successMsg = "Work hours submitted for employer approval.";
    }

    // BACKEND: Replace these sample totals with database calculations
    double approvedHours = 8.0;
    double pendingHours = 3.0;
    double approvedEarnings = 96.00;
%>

    <div class="navbar">
        <a class="brand" href="studentDashboard.jsp">UniGig+-</a>
        <div class="nav-right">
            <a href="studentDashboard.jsp">Dashboard</a>
            <a href="index.jsp">Job List</a>
            <a href="myApplications.jsp">My Applications</a>
            <a href="workLog.jsp">Work Log</a>
            <a href="studentJoblist.jsp">Job List</a>
            <a class="login-btn" href="LogoutServlet" onclick="return confirm('Are you sure you want to log out?');">Logout</a>
        </div>
    </div>

    <div class="container">

        <h1 class="section-title">Work Log &amp; Earnings</h1>
        <p class="result-count">Submit your working hours for approved jobs and track confirmed pay.</p>

        <!-- Earnings Summary -->
        <div class="summary-row">
            <div class="stat-card">
                <p class="stat-number"><%= String.format("%.1f", approvedHours) %> hrs</p>
                <p class="stat-label">Approved Hours</p>
            </div>
            <div class="stat-card">
                <p class="stat-number"><%= String.format("%.1f", pendingHours) %> hrs</p>
                <p class="stat-label">Pending Approval</p>
            </div>
            <div class="stat-card">
                <p class="stat-number">RM <%= String.format("%.2f", approvedEarnings) %></p>
                <p class="stat-label">Approved Earnings</p>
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

        <!-- Submit Work Hours Form -->
        <div class="panel-box">
            <div class="panel-header">
                <h2>Log Working Hours</h2>
            </div>

            <div id="clientError" class="msg-error" style="display: none;"></div>

            <!-- BACKEND: replace "SubmitWorkLogServlet" with your actual Servlet URL -->
            <form action="SubmitWorkLogServlet" method="post" onsubmit="return checkWorkLog();">
                <div class="form-group half-field">
                    <label for="jobId">Select Approved Job</label>
                    <select id="jobId" name="jobId" required>
                        <option value="">-- Choose a job --</option>
                        <%-- BACKEND: Populate dropdown with the student's approved jobs --%>
                        <option value="1">Event Usher (RM 12/hr)</option>
                    </select>
                </div>

                <div class="form-group half-field">
                    <label for="workDate">Work Date</label>
                    <input type="date" id="workDate" name="workDate" required>
                </div>

                <div class="form-group half-field">
                    <label for="hoursWorked">Hours Worked</label>
                    <input type="number" id="hoursWorked" name="hoursWorked" step="0.5" min="0.5" max="24" placeholder="e.g. 4" required>
                </div>

                <div class="form-group half-field">
                    <label for="notes">Task Notes (Optional)</label>
                    <input type="text" id="notes" name="notes" placeholder="e.g. Helped register guests at main hall">
                </div>

                <button type="submit" class="btn">Submit Hours</button>
            </form>
        </div>

        <!-- Submitted Work Logs Table -->
        <div class="panel-box">
            <div class="panel-header">
                <h2>Submitted Work Logs</h2>
            </div>

            <table class="data-table">
                <thead>
                    <tr>
                        <th>Date</th>
                        <th>Job Title</th>
                        <th>Hours</th>
                        <th>Rate</th>
                        <th>Earnings</th>
                        <th>Notes</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <%-- BACKEND: Replace sample rows with a loop from your WorkLogDAO --%>
                    <tr>
                        <td>05 Dec 2026</td>
                        <td>Event Usher</td>
                        <td>4.0 hrs</td>
                        <td>RM 12/hr</td>
                        <td>RM 48.00</td>
                        <td>Morning convocation hall duty</td>
                        <td><span class="status-badge status-approved">Approved</span></td>
                    </tr>
                    <tr>
                        <td>06 Dec 2026</td>
                        <td>Event Usher</td>
                        <td>4.0 hrs</td>
                        <td>RM 12/hr</td>
                        <td>RM 48.00</td>
                        <td>Afternoon guest registration</td>
                        <td><span class="status-badge status-approved">Approved</span></td>
                    </tr>
                    <tr>
                        <td>12 Dec 2026</td>
                        <td>Event Usher</td>
                        <td>3.0 hrs</td>
                        <td>RM 12/hr</td>
                        <td>RM 36.00</td>
                        <td>Student orientation booth</td>
                        <td><span class="status-badge status-pending">Pending</span></td>
                    </tr>
                </tbody>
            </table>
        </div>

    </div>

    <div class="footer">
        &copy; 2026 UniGig+- | Campus Part-Time Job Platform
    </div>

    <script>
        function checkWorkLog() {
            var hours = parseFloat(document.getElementById("hoursWorked").value);
            var errorBox = document.getElementById("clientError");

            if (isNaN(hours) || hours <= 0 || hours > 24) {
                errorBox.innerHTML = "Please enter valid working hours (between 0.5 and 24).";
                errorBox.style.display = "block";
                return false;
            }

            errorBox.style.display = "none";
            return true;
        }
    </script>

</body>
</html>