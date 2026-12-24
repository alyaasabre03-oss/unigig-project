<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.UniGig.model.Job"%>
<%@page import="dao.JobDAO"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Job Details | UniGig+-</title>
    <link rel="stylesheet" href="css/dashboard.css">
</head>
<body>
<%
    // 1. Check if a Servlet already sent the Job object
    Job job = (Job) request.getAttribute("job");
    String errorMsg = "";

    // 2. If opened directly via jobDetails.jsp?id=..., load from database
    if (job == null) {
        String idParam = request.getParameter("id");

        if (idParam == null || idParam.trim().equals("")) {
            errorMsg = "No job was selected. Please return to the Job List.";
        } else {
            try {
                int jobId = Integer.parseInt(idParam.trim());
                JobDAO jobDAO = new JobDAO();
                // BACKEND: replace getJobById(jobId) with your exact JobDAO method name
                job = jobDAO.getJobById(jobId);

                if (job == null) {
                    errorMsg = "Sorry, this job was not found or is no longer available.";
                }
            } catch (NumberFormatException e) {
                errorMsg = "Invalid job ID.";
            } catch (Exception e) {
                errorMsg = "Unable to load job details from the database right now.";
            }
        }
    }
%>

    <div class="navbar">
        <a class="brand" href="index.jsp">UniGig+-</a>
        <div class="nav-right">
            <a href="index.jsp">Job List</a>
            <a class="login-btn" href="login.jsp">Login / Register</a>
        </div>
    </div>
    <div class="container">
        <div class="details-box">

            <%
                if (!errorMsg.equals("")) {
            %>
                <div class="msg-error"><%= errorMsg %></div>
                <div class="details-actions">
                    <a class="btn btn-secondary" href="index.jsp">Back to Job List</a>
                </div>
            <%
                } else {
            %>
                <!-- Job Title & Rate -->
                <div class="details-header">
                    <h2><%= job.getJobTitle() %></h2>
                    <!-- BACKEND: replace with employer name once JobDAO joins the users table -->
                    <p class="details-employer">Posted by: Campus Employer</p>
                    <span class="job-rate">RM <%= job.getHourlyRate() %>/hr</span>
                    <span class="job-tag"><%= job.getSkills() %></span>
                </div>

                <!-- Job Information Table -->
                <table class="details-table">
                    <tr>
                        <th>Location</th>
                        <td><%= job.getLocation() %></td>
                    </tr>
                    <tr>
                        <th>Required Skill</th>
                        <td><%= job.getSkills() %></td>
                    </tr>
                    <tr>
                        <th>Hourly Rate</th>
                        <td>RM <%= job.getHourlyRate() %> / hour</td>
                    </tr>
                    <tr>
                        <th>Work Dates</th>
                        <td><%= job.getStart() %> to <%= job.getEnd() %></td>
                    </tr>
                </table>

                <!-- Job Description -->
                <h3 class="details-section-title">Job Description</h3>
                <p class="details-desc"><%= job.getDesc() %></p>

                <!-- Guest Apply Notice -->
                <div class="apply-note">
                    Please <b>log in</b> as a student to apply for this campus job.
                </div>

                <div class="details-actions">
                    <%
                        if (session.getAttribute("userId") != null) {
                    %>
                        <form action="ApplyJobServlet" method="post" style="display: inline;">
                            <input type="hidden" name="jobId" value="<%= job.getJobID() %>">
                            <button type="submit" class="btn">Apply Now</button>
                        </form>
                    <%
                        } else {
                    %>
                        <a class="btn" href="login.jsp">Login to Apply</a>
                    <%
                        }
                    %>
                    <a class="btn btn-secondary" href="index.jsp">Back to Job List</a>
                </div>
        </div>

    <div class="footer">
        &copy; 2026 UniGig+- | Campus Part-Time Job Platform
    </div>

</body>
</html>