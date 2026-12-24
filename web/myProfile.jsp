<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="com.UniGig.model.User"%>
<%@page import="dao.UserDAO"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Profile | UniGig+-</title>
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

    int userID = (userIdObj != null) ? userIdObj.intValue() : 0;
    // To preview a real siswaGigs student before LoginServlet is done, temporarily set: int userID = 1;

    // 2. Read status messages from UpdateProfileServlet
    String successMsg = (String) request.getAttribute("successMsg");
    String errorMsg = (String) request.getAttribute("errorMsg");
    String msg = request.getParameter("msg");

    if (successMsg == null) {
        if ("updated".equals(msg)) {
            successMsg = "Profile updated successfully!";
        } else if ("password_updated".equals(msg)) {
            successMsg = "Password changed successfully!";
        }
    }

    // 3. Load student details from siswaGigs database
    User user = (User) request.getAttribute("userProfile");
    String dbError = "";

    if (user == null) {
        if (userID > 0) {
            try {
                UserDAO userDAO = new UserDAO();
                user = userDAO.getUserByID(userID);
                if (user == null) {
                    dbError = "Student account was not found in the database.";
                }
            } catch (Exception e) {
                e.printStackTrace();
                dbError = "Unable to load your profile from the database right now.";
            }
        } else {
            dbError = "Please log in to view and edit your profile.";
        }
    }

    // 4. Safe display values (avoids printing "null")
    String fullName = "";
    String email = "";
    String studNum = "-";
    String phoneNum = "";
    String role = "Student";
    String memberSince = "-";
    String initial = "S";

    if (user != null) {
        if (user.getFullName() != null) fullName = user.getFullName();
        if (user.getEmail() != null) email = user.getEmail();
        if (user.getStudNum() != null && !user.getStudNum().trim().equals("")) studNum = user.getStudNum().trim();
        if (user.getPhoneNum() != null) phoneNum = user.getPhoneNum();
        if (user.getRole() != null && !user.getRole().trim().equals("")) {
            String rawRole = user.getRole().trim();
            role = rawRole.substring(0, 1).toUpperCase() + rawRole.substring(1).toLowerCase();
        }
        if (user.getCreatedAt() != null) {
            memberSince = new SimpleDateFormat("dd MMM yyyy").format(user.getCreatedAt());
        }
        if (fullName.trim().length() > 0) {
            initial = fullName.trim().substring(0, 1).toUpperCase();
        }
    }
%>

    <!-- Student Top Navigation Bar -->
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

    <!-- Main Content -->
    <div class="container">

        <h1 class="section-title">My Profile</h1>
        <p class="result-count">View and update your student account details.</p>

        <% if (successMsg != null && !successMsg.equals("")) { %>
            <div class="msg-success"><%= successMsg %></div>
        <% } %>

        <% if (errorMsg != null && !errorMsg.equals("")) { %>
            <div class="msg-error"><%= errorMsg %></div>
        <% } %>

        <% if (!dbError.equals("")) { %>
            <div class="panel-box">
                <div class="no-results" style="display: block;"><%= dbError %></div>
            </div>
        <% } else { %>
            <div class="profile-header">
                <div class="profile-avatar"><%= initial %></div>
                <div class="profile-info">
                    <h2><%= fullName %></h2>
                    <p><%= email %></p>
                    <span class="role-badge"><%= role %></span>
                </div>
            </div>

            <!-- Edit Student Details Form -->
            <div class="panel-box">
                <div class="panel-header">
                    <h2>Student Account Details</h2>
                </div>

                <div id="profileError" class="msg-error" style="display: none;"></div>

                <form action="UpdateProfileServlet" method="post" onsubmit="return checkProfileForm();">
                    <input type="hidden" name="action" value="updateProfile">
                    <input type="hidden" name="sourcePage" value="myProfile.jsp">

                    <div class="form-group half-field">
                        <label for="fullName">Full Name</label>
                        <input type="text" id="fullName" name="fullName" value="<%= fullName %>" required>
                    </div>

                    <div class="form-group half-field">
                        <label for="phoneNum">Phone Number</label>
                        <input type="text" id="phoneNum" name="phoneNum" value="<%= phoneNum %>" placeholder="e.g. 012-3456789" required>
                    </div>

                    <div class="form-group half-field">
                        <label for="email">Email Address (Login ID)</label>
                        <input type="email" id="email" name="email" value="<%= email %>" readonly>
                    </div>

                    <div class="form-group half-field">
                        <label for="studNum">Student Number</label>
                        <input type="text" id="studNum" name="studNum" value="<%= studNum %>" readonly>
                    </div>

                    <div class="form-group half-field">
                        <label for="role">Account Role</label>
                        <input type="text" id="role" name="role" value="<%= role %>" readonly>
                    </div>

                    <div class="form-group half-field">
                        <label for="memberSince">Member Since</label>
                        <input type="text" id="memberSince" name="memberSince" value="<%= memberSince %>" readonly>
                    </div>

                    <div>
                        <button type="submit" class="btn">Save Changes</button>
                        <a class="btn btn-secondary" href="studentDashboard.jsp">Back to Dashboard</a>
                    </div>
                </form>
            </div>

            <!-- Change Password Form -->
            <div class="panel-box">
                <div class="panel-header">
                    <h2>Change Password</h2>
                </div>

                <div id="passError" class="msg-error" style="display: none;"></div>

                <form action="UpdateProfileServlet" method="post" onsubmit="return checkPasswordForm();">
                    <input type="hidden" name="action" value="changePassword">
                    <input type="hidden" name="sourcePage" value="myProfile.jsp">

                    <div class="form-group">
                        <label for="currentPassword">Current Password</label>
                        <input type="password" id="currentPassword" name="currentPassword" placeholder="Enter current password" required>
                    </div>

                    <div class="form-group half-field">
                        <label for="newPassword">New Password</label>
                        <input type="password" id="newPassword" name="newPassword" placeholder="At least 6 characters" minlength="6" required>
                    </div>

                    <div class="form-group half-field">
                        <label for="confirmPassword">Confirm New Password</label>
                        <input type="password" id="confirmPassword" name="confirmPassword" placeholder="Re-enter new password" required>
                    </div>

                    <div>
                        <button type="submit" class="btn">Update Password</button>
                    </div>
                </form>
            </div>
        <% } %>

    </div>

    <div class="footer">
        &copy; 2026 UniGig+- | Campus Part-Time Job Platform
    </div>

    <script>
        function checkProfileForm() {
            var name = document.getElementById("fullName").value.trim();
            var phone = document.getElementById("phoneNum").value.trim();
            var errorBox = document.getElementById("profileError");

            if (name === "" || phone === "") {
                errorBox.innerHTML = "Full name and phone number cannot be empty.";
                errorBox.style.display = "block";
                return false;
            }
            errorBox.style.display = "none";
            return true;
        }

        function checkPasswordForm() {
            var newPass = document.getElementById("newPassword").value;
            var confirmPass = document.getElementById("confirmPassword").value;
            var errorBox = document.getElementById("passError");

            if (newPass.length < 6) {
                errorBox.innerHTML = "New password must be at least 6 characters.";
                errorBox.style.display = "block";
                return false;
            }
            if (newPass !== confirmPass) {
                errorBox.innerHTML = "New passwords do not match. Please check again.";
                errorBox.style.display = "block";
                return false;
            }
            errorBox.style.display = "none";
            return true;
        }
    </script>

</body>
</html>