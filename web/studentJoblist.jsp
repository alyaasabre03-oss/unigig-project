<%-- 
    Document   : studentJoblist
    Created on : Dec 27, 2026, 3:33:40 PM
    Author     : user
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="com.UniGig.model.Job"%>
<%@page import="dao.JobDAO"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Job List | UniGig+-</title>
    <link rel="stylesheet" href="css/dashboard.css">
</head>
<body>

<%
    // Prevent browser Back button from showing cached pages after logout
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    // 1. Session check (uncomment once LoginServlet saves userId and role in session)
    /*
    Integer userIdObj = (Integer) session.getAttribute("userId");
    String roleCheck = (String) session.getAttribute("role");
    if (userIdObj == null || !"student".equalsIgnoreCase(roleCheck)) {
        response.sendRedirect("login.jsp");
        return;
    }
    */

    // 2. Read optional success or error messages from ApplyJobServlet
    String successMsg = (String) request.getAttribute("successMsg");
    String errorMsg = (String) request.getAttribute("errorMsg");

    if (successMsg == null && "applied".equals(request.getParameter("msg"))) {
        successMsg = "Job application submitted successfully!";
    } else if (errorMsg == null && "exists".equals(request.getParameter("error"))) {
        errorMsg = "You have already applied for this job.";
    }

    // 3. Read filter values from URL parameters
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

    // 4. Load dropdown options and filtered active jobs from siswaGigs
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
        dbError = "Unable to load campus jobs from the database right now.";
    }

    int totalJobs = (jobList != null) ? jobList.size() : 0;
    SimpleDateFormat dateFmt = new SimpleDateFormat("dd MMM yyyy");
%>

    <!-- Student Top Navigation Bar -->
    <div class="navbar">
        <a class="brand" href="studentDashboard.jsp">UniGig+-</a>
        <div class="nav-right">
            <a href="studentDashboard.jsp">Dashboard</a>
            <a href="studentJoblist.jsp">Job List</a>
            <a href="myApplications.jsp">My Applications</a>
            <a href="workLog.jsp">Work Log</a>
            <a href="myProfile.jsp">My Profile</a>
            <a class="login-btn" href="LogoutServlet" onclick="return confirm('Are you sure you want to log out?');">Logout</a>
        </div>
    </div>

    <!-- Main Content -->
    <div class="container">

        <h1 class="section-title">Available Campus Jobs</h1>
        <p class="result-count">Total: <%= totalJobs %> active job(s) found</p>

        <% if (successMsg != null && !successMsg.equals("")) { %>
            <div class="msg-success"><%= successMsg %></div>
        <% } %>

        <% if (errorMsg != null && !errorMsg.equals("")) { %>
            <div class="msg-error"><%= errorMsg %></div>
        <% } %>

        <div class="panel-box">
            <div class="panel-header">
                <h2>Browse Jobs</h2>
                <a class="btn btn-secondary btn-small" href="myApplications.jsp">My Applications</a>
            </div>

            <!-- Database-Backed Filter Bar -->
            <form action="studentJoblist.jsp" method="get" class="filter-bar">
                <input type="text" name="keyword" value="<%= keyword %>" placeholder="Title, skill, or location..." style="padding: 7px 10px; font-size: 14px; border: 1px solid #b8a3bc; border-radius: 4px; width: 200px; margin-right: 8px;">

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

                <button type="submit" class="btn btn-small">Filter</button>
                <a class="btn btn-secondary btn-small" href="studentJoblist.jsp">Reset</a>
            </form>

            <% if (!dbError.equals("")) { %>
                <div class="no-results" style="display: block;">
                    <%= dbError %>
                </div>
            <% } else if (jobList != null && !jobList.isEmpty()) { %>
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Job Title</th>
                            <th>Location</th>
                            <th>Required Skill</th>
                            <th>Rate</th>
                            <th>Work Dates</th>
                            <th>Deadline</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            for (int i = 0; i < jobList.size(); i++) {
                                Job job = jobList.get(i);

                                int jobID = job.getJobID();
                                String title = (job.getJobTitle() != null) ? job.getJobTitle() : "Campus Job";
                                String location = (job.getLocation() != null && !job.getLocation().trim().equals("")) ? job.getLocation() : "-";
                                String jobSkill = (job.getSkills() != null && !job.getSkills().trim().equals("")) ? job.getSkills() : "-";
                                String startStr = (job.getStart() != null) ? dateFmt.format(job.getStart()) : "-";
                                String endStr = (job.getEnd() != null) ? dateFmt.format(job.getEnd()) : "-";
                                String deadlineStr = (job.getAppDeadline() != null) ? dateFmt.format(job.getAppDeadline()) : "-";
                                String status = (job.getJobStatus() != null && !job.getJobStatus().trim().equals("")) ? job.getJobStatus().trim().toUpperCase() : "ACTIVE";
                        %>
                            <tr>
                                <td>#<%= jobID %></td>
                                <td><%= title %></td>
                                <td><%= location %></td>
                                <td><%= jobSkill %></td>
                                <td>RM <%= String.format("%.2f", job.getHourlyRate()) %>/hr</td>
                                <td><%= startStr %> - <%= endStr %></td>
                                <td><%= deadlineStr %></td>
                                <td><span class="status-badge status-active"><%= status %></span></td>
                                <td class="table-actions">
                                    <a class="btn btn-secondary btn-small" href="jobDetails.jsp?id=<%= jobID %>">View</a>
                                    <form action="ApplyJobServlet" method="post" style="display: inline;" onsubmit="return confirmApply();">
                                        <input type="hidden" name="jobID" value="<%= jobID %>">
                                        <button type="submit" class="btn btn-success btn-small">Apply</button>
                                    </form>
                                </td>
                            </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            <% } else { %>
                <div class="no-results" style="display: block;">
                    No jobs match your filter or no active jobs are available right now.
                </div>
            <% } %>
        </div>

    </div>

    <div class="footer">
        &copy; 2026 UniGig+- | Campus Part-Time Job Platform
    </div>

    <script>
        function confirmApply() {
            return confirm("Submit your application for this job?");
        }
    </script>

</body>
</html>