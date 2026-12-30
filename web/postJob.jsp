<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Post Job | UniGig+-</title>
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

    String errorMsg = (String) request.getAttribute("errorMsg");

    // Check if Employer clicked "Edit" from employerDashboard.jsp?editId=...
    String editId = request.getParameter("editId");
    boolean isEdit = (editId != null && !editId.trim().equals(""));

    String pageHeading = isEdit ? "Edit Job Listing" : "Post a New Campus Job";
    String submitLabel = isEdit ? "Save Changes" : "Publish Job";
    String formAction = isEdit ? "update" : "create";

    // Default values (empty for new job, pre-filled when editing)
    String jobTitle = "";
    String location = "";
    String skills = "";
    String hourlyRate = "";
    String status = "ACTIVE";
    String startDate = "";
    String endDate = "";
    String desc = "";

    if (isEdit) {
        try {
            dao.JobDAO jobDAO = new dao.JobDAO();
            com.UniGig.model.Job job = jobDAO.getJobById(Integer.parseInt(editId.trim()));
            if (job != null) {
                if (job.getJobTitle() != null) jobTitle = job.getJobTitle();
                if (job.getLocation() != null) location = job.getLocation();
                if (job.getSkills() != null) skills = job.getSkills();
                hourlyRate = String.valueOf(job.getHourlyRate());
                if (job.getJobStatus() != null) status = job.getJobStatus().trim().toUpperCase();
                if (job.getStart() != null) startDate = job.getStart().toString();
                if (job.getEnd() != null) endDate = job.getEnd().toString();
                if (job.getDesc() != null) desc = job.getDesc();
            }
        } catch (Exception e) {
            errorMsg = "Could not load job details for editing.";
        }
    }
    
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

        <h1 class="section-title"><%= pageHeading %></h1>
        <p class="result-count">Fill in the job details below so university students can apply.</p>

        <%
            if (errorMsg != null && !errorMsg.equals("")) {
        %>
            <div class="msg-error"><%= errorMsg %></div>
        <%
            }
        %>

        <div class="panel-box">
            <div id="clientError" class="msg-error" style="display: none;"></div>

            <!-- BACKEND: replace "ManageJobServlet" with your actual Servlet URL pattern -->
            <form action="ManageJobServlet" method="post" onsubmit="return checkJobForm();">
                <input type="hidden" name="action" value="<%= formAction %>">
                <%
                    if (isEdit) {
                %>
                    <input type="hidden" name="jobId" value="<%= editId %>">
                <%
                    }
                %>

                <div class="form-group">
                    <label for="jobTitle">Job Title</label>
                    <input type="text" id="jobTitle" name="jobTitle" value="<%= jobTitle %>" placeholder="e.g. Convocation Event Usher" required>
                </div>

                <div class="form-group half-field">
                    <label for="location">Location</label>
                    <input type="text" id="location" name="location" value="<%= location %>" placeholder="e.g. Main Hall / Library" required>
                </div>

                <div class="form-group half-field">
                    <label for="skills">Required Skill / Category</label>
                    <select id="skills" name="skills" required>
                        <option value="">-- Select category --</option>
                        <option value="Events" <%= skills.equals("Events") ? "selected" : "" %>>Events</option>
                        <option value="Library" <%= skills.equals("Library") ? "selected" : "" %>>Library</option>
                        <option value="Admin" <%= skills.equals("Admin") ? "selected" : "" %>>Admin</option>
                        <option value="IT Support" <%= skills.equals("IT Support") ? "selected" : "" %>>IT Support</option>
                        <option value="Cafe / Retail" <%= skills.equals("Cafe / Retail") ? "selected" : "" %>>Cafe / Retail</option>
                    </select>
                </div>

                <div class="form-group half-field">
                    <label for="hourlyRate">Hourly Rate (RM)</label>
                    <input type="number" id="hourlyRate" name="hourlyRate" value="<%= hourlyRate %>" step="0.50" min="1" max="200" placeholder="e.g. 12.00" required>
                </div>

                <div class="form-group half-field">
                    <label for="status">Listing Status</label>
                    <select id="status" name="status" required>
                        <option value="ACTIVE" <%= status.equals("ACTIVE") ? "selected" : "" %>>Active (Accepting Applicants)</option>
                        <option value="CLOSED" <%= status.equals("CLOSED") ? "selected" : "" %>>Closed</option>
                    </select>
                </div>

                <div class="form-group half-field">
                    <label for="start">Start Date</label>
                    <input type="date" id="start" name="start" value="<%= startDate %>" required>
                </div>

                <div class="form-group half-field">
                    <label for="end">End Date</label>
                    <input type="date" id="end" name="end" value="<%= endDate %>" required>
                </div>

                <div class="form-group">
                    <label for="desc">Job Description</label>
                    <textarea id="desc" name="desc" rows="5" placeholder="Describe main tasks, dress code, working hours, or any requirements..." required><%= desc %></textarea>
                    <p class="helper-text">Keep it clear so students know exactly what to expect before applying.</p>
                </div>

                <button type="submit" class="btn"><%= submitLabel %></button>
                <a class="btn btn-secondary" href="employerDashboard.jsp">Cancel</a>
            </form>
        </div>

    </div>

    <div class="footer">
        &copy; 2026 UniGig+- | Campus Part-Time Job Platform
    </div>

    <script>
        function checkJobForm() {
            var title = document.getElementById("jobTitle").value.trim();
            var rate = parseFloat(document.getElementById("hourlyRate").value);
            var start = document.getElementById("start").value;
            var end = document.getElementById("end").value;
            var errorBox = document.getElementById("clientError");

            if (title === "") {
                errorBox.innerHTML = "Please enter a job title.";
                errorBox.style.display = "block";
                return false;
            }

            if (isNaN(rate) || rate <= 0) {
                errorBox.innerHTML = "Hourly rate must be greater than RM 0.";
                errorBox.style.display = "block";
                return false;
            }

            if (start !== "" && end !== "" && end < start) {
                errorBox.innerHTML = "End date cannot be earlier than the start date.";
                errorBox.style.display = "block";
                return false;
            }

            errorBox.style.display = "none";
            return true;
        }
    </script>

</body>
</html>