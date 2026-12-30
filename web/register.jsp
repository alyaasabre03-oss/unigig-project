<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register | UniGig+-</title>
    <link rel="stylesheet" href="css/dashboard.css">
</head>
<body>

<%
    String errorMsg = (String) request.getAttribute("errorMsg");
%>
    <div class="navbar">
        <a class="brand" href="index.jsp">UniGig+-</a>
        <div class="nav-right">
            <a href="index.jsp">Job List</a>
            <a class="login-btn" href="login.jsp">Login / Register</a>
        </div>
    </div>

    <div class="container">
        <div class="auth-box">
            <h2>Create an Account</h2>
            <p class="auth-subtitle">Join UniGig+- as a student or campus employer.</p>

            <%
                if (errorMsg != null && !errorMsg.equals("")) {
            %>
                <div class="msg-error"><%= errorMsg %></div>
            <%
                }
            %>

            <!-- Client-side validation message (shown by JS if passwords don't match) -->
            <div id="clientError" class="msg-error" style="display: none;"></div>

            <!-- BACKEND: replace "RegisterServlet" with your actual Servlet URL pattern -->
            <form action="RegisterServlet" method="post" onsubmit="return checkForm();">
                <div class="form-group">
                    <label for="fullName">Full Name</label>
                    <input type="text" id="fullName" name="fullName" placeholder="Enter your full name" required>
                </div>

                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" placeholder="example@student.uitm.edu.my" required>
                </div>
                
                <div class="form-group">
                    <label for="PhoneNum">Phone Number</label>
                    <input type="text" id="PhoneNum" name="PhoneNum" placeholder="e.g. 0123456789" required>
                </div>
                
                <div class="form-group">
                    <label for="studNum">Student Number (for Students)</label>
                    <input type="text" id="studNum" name="studNum" placeholder="e.g. 2024123456">
                </div>

                <div class="form-group">
                    <label for="role">Register As</label>
                    <select id="role" name="role" required>
                        <option value="STUDENT">Student</option>
                        <option value="EMPLOYER">Employer</option>
                    </select>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" placeholder="At least 6 characters" minlength="6" required>
                </div>

                <div class="form-group">
                    <label for="confirmPassword">Confirm Password</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" placeholder="Re-enter your password" required>
                </div>

                <button type="submit" class="btn btn-full">Register</button>
            </form>

            <p class="auth-link">
                Already have an account? <a href="login.jsp">Login here</a>
            </p>
        </div>
    </div>
    <div class="footer">
        &copy; 2026 UniGig+- | Campus Part-Time Job Platform
    </div>
            
<script>
    function checkForm() {
        var password = document.getElementById("password").value;
        var confirmPassword = document.getElementById("confirmPassword").value;
        var clientErrorDiv = document.getElementById("clientError");

        if (password.length < 6) {
            clientErrorDiv.innerHTML = "Password must be at least 6 characters.";
            clientErrorDiv.style.display = "block";
            return false;
        }

        if (password !== confirmPassword) {
            clientErrorDiv.innerHTML = "Passwords do not match. Please check again.";
            clientErrorDiv.style.display = "block";
            return false;
        }

        clientErrorDiv.style.display = "none";
        return true;
    }
</script>
</body>
</html>