<%-- 
    Document   : index
    Created on : Dec 24, 2026, 10:36:28 PM
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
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
    // 1. Read filter values from URL parameters
    String keyword = request.getParameter("keyword");
    keyword = (keyword != null) ? keyword.trim() : "";

    String locationFilter = request.getParameter("location");
    locationFilter = (locationFilter != null) ? locationFilter.trim() : "";

    String skillFilter = request.getParameter("skill");
    skillFilter = (skillFilter != null) ? skillFilter.trim() : "";

    String minRateParam = request.getParameter("minRate");
    double minRate = 0;
    if (minRateParam != null && !minRateParam.trim().equals("")) {
        try {
            minRate = Double.parseDouble(minRateParam.trim());
        } catch (NumberFormatException e) {
            minRate = 0;
        }
    }

    // 2. Load dropdown options and filtered active jobs from siswaGigs
    List<String> locations = new ArrayList<String>();
    List<String> skills = new ArrayList<String>();
    List<Job> jobList = (List<Job>) request.getAttribute("jobList");
    String dbError = "";

    try {
        JobDAO jobDAO = new JobDAO();
        locations = jobDAO.getDistinctLocations();
        skills = jobDAO.getDistinctSkills();

        if (jobList == null) {
            jobList = jobDAO.searchActiveJobs(keyword, locationFilter, skillFilter, minRate);
        }
    } catch (Exception e) {
        e.printStackTrace();
        dbError = "Unable to load jobs from the database right now.";
    }

    int totalJobs = (jobList != null) ? jobList.size() : 0;
%>

    <div class="navbar">
        <a class="brand" href="index.jsp">UniGig+-</a>
        <div class="nav-right">
            <a href="index.jsp">Job List</a>
            <a class="login-btn" href="login.jsp">Login / Register</a>
        </div>
    </div>

    <div class="container">

        <!-- Hero Banner + DB Filters -->
        <div class="hero">
            <h1>Find Part-Time Campus Jobs</h1>
            <p>Browse available jobs around university, log in to apply, and track your earnings easily.</p>

            <!-- Works directly via JobDAO; change action to "JobSearchServlet" later if preferred -->
            <form action="index.jsp" method="get" class="search-box">
                <input type="text" name="keyword" value="<%= keyword %>" placeholder="Search title, skill, or location...">

                <select name="location">
                    <option value="">All locations</option>
                    <%
                        for (int i = 0; i < locations.size(); i++) {
                            String locOpt = locations.get(i);
                            String selected = locOpt.equals(locationFilter) ? "selected" : "";
                    %>
                        <option value="<%= locOpt %>" <%= selected %>><%= locOpt %></option>
                    <%
                        }
                    %>
                </select>

                <select name="skill">
                    <option value="">All skills</option>
                    <%
                        for (int i = 0; i < skills.size(); i++) {
                            String skillOpt = skills.get(i);
                            String selected = skillOpt.equals(skillFilter) ? "selected" : "";
                    %>
                        <option value="<%= skillOpt %>" <%= selected %>><%= skillOpt %></option>
                    <%
                        }
                    %>
                </select>

                <select name="minRate">
                    <option value="">Any rate</option>
                    <option value="10" <%= minRate == 10 ? "selected" : "" %>>RM 10+/hr</option>
                    <option value="12" <%= minRate == 12 ? "selected" : "" %>>RM 12+/hr</option>
                    <option value="15" <%= minRate == 15 ? "selected" : "" %>>RM 15+/hr</option>
                </select>

                <button type="submit" class="btn">Filter</button>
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
                        String title = (job.getJobTitle() != null) ? job.getJobTitle() : "Campus Job";
                        String desc = (job.getDesc() != null) ? job.getDesc() : "";
                        String skill = (job.getSkills() != null) ? job.getSkills().trim() : "";
                        String loc = (job.getLocation() != null) ? job.getLocation().trim() : "";
                        String startStr = (job.getStart() != null) ? job.getStart().toString() : "-";
                        String endStr = (job.getEnd() != null) ? job.getEnd().toString() : "-";
            %>
                <div class="job-card">
                    <h3><%= title %></h3>
                    <p class="job-employer">Campus Employer</p>
                    <span class="job-rate">RM <%= String.format("%.2f", job.getHourlyRate()) %>/hr</span>
                    <p class="job-desc"><%= desc %></p>
                    <div>
                        <% if (!skill.equals("")) { %>
                            <span class="job-tag"><%= skill %></span>
                        <% } %>
                        <% if (!loc.equals("")) { %>
                            <span class="job-tag"><%= loc %></span>
                        <% } %>
                    </div>
                    <p class="job-date">Dates: <%= startStr %> - <%= endStr %></p>
                    <a class="btn" href="jobDetails.jsp?id=<%= job.getJobID() %>">View details</a>
                </div>
            <%
                    }
                } else {
            %>
                <div class="no-results" style="display: block;">
                    No jobs match your filter or no active jobs are available right now.
                </div>
            <%
                }
            %>
        </div>

    </div>

    <div class="footer">
        &copy; 2026 UniGig+- | Campus Part-Time Job Platform
    </div>

</body>
</html>