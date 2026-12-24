<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login | UniGig+-</title>
    <link rel="stylesheet" href="css/dashboard.css">
</head>
<body>
<%
    String errorMsg = (String) request.getAttribute("errorMsg");
    String successMsg = (String) request.getAttribute("successMsg");

    if (errorMsg == null && "1".equals(request.getParameter("error"))) {
        errorMsg = "Invalid email or password. Please try again.";
    }
    if (successMsg == null && "1".equals(request.getParameter("registered"))) {
        successMsg = "Account created successfully! Please log in.";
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
        <div class="auth-box">
            <h2>Login to UniGig+-</h2>
            <p class="auth-subtitle">Sign in to apply for campus jobs or manage listings.</p>
            <%
                if (errorMsg != null && !errorMsg.equals("")) {
            %>
                <div class="msg-error"><%= errorMsg %></div>
            <%
                }
                if (successMsg != null && !successMsg.equals("")) {
            %>
                <div class="msg-success"><%= successMsg %></div>
            <%
                }
            %>
            <form action="LoginServlet" method="post">
                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" placeholder="example@student.uitm.edu.my" required>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" placeholder="Enter your password" required>
                </div>

                <button type="submit" class="btn btn-full">Login</button>
            </form>

            <p class="auth-link">
                Don't have an account? <a href="register.jsp">Register here</a>
            </p>
        </div>
    </div>
    <div class="footer">
        &copy; 2026 UniGig+- | Campus Part-Time Job Platform
    </div>

</body>
</html>