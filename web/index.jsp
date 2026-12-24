<%-- 
    Document   : index
    Created on : Dec 24, 2026, 10:36:28 PM
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.UniGig.model.Job"%>
<%@page import="dao.JobDAO"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>UniGig+- | Campus Part-Time Jobs</title>
        <link rel="stylesheet" href="css/dashboard.css">
    </head>
    <body>
<%
    // 1. Check if a Servlet already sent a filtered jobList to this page
    List<Job> jobList = (List<Job>) request.getAttribute("jobList");
    String dbError = "";

    // 2. If opened directly (no Servlet), load all active jobs from the database
    if (jobList == null) {
        try {
            JobDAO jobDAO = new JobDAO();
            jobList = jobDAO.getAllActiveJobs();
        } catch (Exception e) {
            dbError = "Unable to load jobs from the database right now.";
        }
    }

    // 3. Keep the user's search text/selection after submitting the form
    String keyword = request.getParameter("keyword");
    if (keyword == null) {
        keyword = "";
    }
    String category = request.getParameter("category");
    if (category == null) {
        category = "";
    }

    int totalJobs = 0;
    if (jobList != null) {
        totalJobs = jobList.size();
    }
%>

    <!-- Top Navigation Bar -->
    <div class="navbar">
        <a class="brand" href="index.jsp">UniGig+-</a>
        <div class="nav-right">
            <a href="index.jsp">Job List</a>
            <a class="login-btn" href="login.jsp">Login / Register</a>
        </div>
    </div>

    <!-- Main Content -->
    <div class="container">

        <!-- Hero Banner + Search -->
        <div class="hero">
            <h1>Find Part-Time Campus Jobs</h1>
            <p>Browse available jobs around university, log in to apply, and track your earnings easily.</p>

            <!-- BACKEND: replace "JobSearchServlet" with your actual Servlet URL pattern -->
            <form action="JobSearchServlet" method="get" class="search-box">
                <input type="text" name="keyword" value="<%= keyword %>" placeholder="Search job title...">
                <select name="category">
                    <option value="">All categories</option>
                    <!-- BACKEND: change options if filtering by location or required_skill instead -->
                    <option value="Events" <%= category.equals("Events") ? "selected" : "" %>>Events</option>
                    <option value="Library" <%= category.equals("Library") ? "selected" : "" %>>Library</option>
                    <option value="Admin" <%= category.equals("Admin") ? "selected" : "" %>>Admin</option>
                </select>
                <button type="submit" class="btn">Search</button>
                <a href="index.jsp" class="btn btn-secondary">Reset</a>
            </form>
        </div>

        <!-- Job Listing Section -->
        <h2 class="section-title">Available Jobs</h2>
        <p class="result-count"><%= totalJobs %> job(s) found</p>

        <div class="job-list">
            <%
                if (!dbError.equals("")) {
            %>
                <div class="no-results" style="display: block;">
                    <%= dbError %>
                </div>
            <%
                } else if (jobList != null && !jobList.isEmpty()) {
                    for (int i = 0; i < jobList.size(); i++) {
                        Job job = jobList.get(i);
            %>
                <div class="job-card">
                    <h3><%= job.getJobTitle() %></h3>
                    <!-- BACKEND: replace with employer name once JobDAO joins the users table -->
                    <p class="job-employer">Campus Employer</p>
                    <span class="job-rate">RM <%= job.getHourlyRate() %>/hr</span>
                    <p class="job-desc"><%= job.getDesc() %></p>
                    <div>
                        <span class="job-tag"><%= job.getSkills() %></span>
                        <span class="job-tag"><%= job.getLocation() %></span>
                    </div>
                    <p class="job-date">Dates: <%= job.getStart() %> - <%= job.getEnd() %></p>
                    <a class="btn" href="jobDetails.jsp?id=<%= job.getJobID() %>">View details</a>
                </div>
            <%
                    }
                } else {
            %>
                <div class="no-results" style="display: block;">
                    No jobs match your search or no jobs are available right now.
                </div>
            <%
                }
            %>
        </div>

    </div>

    <!-- Footer -->
    <div class="footer">
        &copy; 2026 UniGig+- | Campus Part-Time Job Platform
    </div>

</body>
</html>