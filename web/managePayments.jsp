<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Payments | UniGig+-</title>
    <link rel="stylesheet" href="css/dashboard.css">
</head>
<body>

<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    // BACKEND: Uncomment once LoginServlet sets userId and role in session
    /*
    String roleCheck = (String) session.getAttribute("role");
    if (session.getAttribute("userId") == null || !"admin".equalsIgnoreCase(roleCheck)) {
        response.sendRedirect("login.jsp");
        return;
    }
    */

    String statusFilter = request.getParameter("status");
    if (statusFilter == null) {
        statusFilter = "";
    }

    String successMsg = (String) request.getAttribute("successMsg");
    String errorMsg = (String) request.getAttribute("errorMsg");

    if (successMsg == null && "paid".equals(request.getParameter("msg"))) {
        successMsg = "Payment status updated to PAID.";
    }

    // BACKEND: Replace sample totals with calculations from PaymentDAO.getAllPayment() and getTotalWagesEarned()
    double totalGross = 324.00;
    double totalFees = 16.20;
    double pendingNet = 79.80;
    double totalPaid = 228.00;
%>

    <!-- Admin Top Navigation Bar -->
    <div class="navbar">
        <a class="brand" href="adminDashboard.html">UniGig+-</a>
        <div class="nav-right">
            <a href="adminDashboard.html">Dashboard</a>
            <a href="manageUsers.jsp">Users</a>
            <a href="manageJobs.jsp">Jobs</a>
            <a href="managePayments.jsp">Payments</a>
            <a class="login-btn" href="LogoutServlet" onclick="return confirm('Are you sure you want to log out?');">Logout</a>
        </div>
    </div>

    <!-- Main Content -->
    <div class="container">

        <h1 class="section-title">Manage Payments</h1>
        <p class="result-count">Review student payout records, 5% processing fees, and mark pending payouts as paid.</p>

        <!-- Payment Summary Cards -->
        <div class="summary-row">
            <div class="stat-card">
                <p class="stat-number">RM <%= String.format("%.2f", totalGross) %></p>
                <p class="stat-label">Total Gross</p>
            </div>
            <div class="stat-card">
                <p class="stat-number">RM <%= String.format("%.2f", totalFees) %></p>
                <p class="stat-label">Processing Fees (5%)</p>
            </div>
            <div class="stat-card">
                <p class="stat-number">RM <%= String.format("%.2f", pendingNet) %></p>
                <p class="stat-label">Pending Payout</p>
            </div>
            <div class="stat-card">
                <p class="stat-number">RM <%= String.format("%.2f", totalPaid) %></p>
                <p class="stat-label">Total Paid</p>
            </div>
        </div>

        <% if (successMsg != null && !successMsg.equals("")) { %>
            <div class="msg-success"><%= successMsg %></div>
        <% } %>

        <% if (errorMsg != null && !errorMsg.equals("")) { %>
            <div class="msg-error"><%= errorMsg %></div>
        <% } %>

        <div class="panel-box">
            <div class="panel-header">
                <h2>Payment Records</h2>
                <a class="btn btn-secondary btn-small" href="adminDashboard.html">Back to Dashboard</a>
            </div>

            <p class="fee-note">Note: Net Amount = Gross Amount &minus; 5% processing fee (Gross = Hours &times; Hourly Rate).</p>

            <!-- Filter by Payment Status -->
            <form action="managePayments.jsp" method="get" class="filter-bar">
                <label for="status">Filter by Status:</label>
                <select id="status" name="status">
                    <option value="">All Status</option>
                    <option value="PENDING" <%= statusFilter.equalsIgnoreCase("PENDING") ? "selected" : "" %>>PENDING</option>
                    <option value="PAID" <%= statusFilter.equalsIgnoreCase("PAID") ? "selected" : "" %>>PAID</option>
                </select>
                <button type="submit" class="btn btn-small">Filter</button>
                <a class="btn btn-secondary btn-small" href="managePayments.jsp">Reset</a>
            </form>

            <table class="data-table">
                <thead>
                    <tr>
                        <th>Payment ID</th>
                        <th>App ID</th>
                        <th>Hours</th>
                        <th>Rate</th>
                        <th>Gross</th>
                        <th>Fee (5%)</th>
                        <th>Net Amount</th>
                        <th>Date</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <%-- BACKEND: Replace sample rows with PaymentDAO.getAllPayment() --%>
                    <tr>
                        <td>#303</td>
                        <td>#103</td>
                        <td>7.0 hrs</td>
                        <td>RM 12.00/hr</td>
                        <td>RM 84.00</td>
                        <td>RM 4.20</td>
                        <td>RM 79.80</td>
                        <td>24 Dec 2026</td>
                        <td><span class="status-badge status-pending">PENDING</span></td>
                        <td class="table-actions">
                            <form action="AdminPaymentServlet" method="post" style="display: inline;" onsubmit="return confirmMarkPaid('#303');">
                                <input type="hidden" name="paymentID" value="303">
                                <input type="hidden" name="status" value="PAID">
                                <button type="submit" class="btn btn-success btn-small">Mark Paid</button>
                            </form>
                        </td>
                    </tr>
                    <tr>
                        <td>#302</td>
                        <td>#102</td>
                        <td>10.0 hrs</td>
                        <td>RM 12.00/hr</td>
                        <td>RM 120.00</td>
                        <td>RM 6.00</td>
                        <td>RM 114.00</td>
                        <td>20 Dec 2026</td>
                        <td><span class="status-badge status-paid">PAID</span></td>
                        <td>Completed</td>
                    </tr>
                    <tr>
                        <td>#301</td>
                        <td>#101</td>
                        <td>10.0 hrs</td>
                        <td>RM 12.00/hr</td>
                        <td>RM 120.00</td>
                        <td>RM 6.00</td>
                        <td>RM 114.00</td>
                        <td>18 Dec 2026</td>
                        <td><span class="status-badge status-paid">PAID</span></td>
                        <td>Completed</td>
                    </tr>
                </tbody>
            </table>
        </div>

    </div>

    <div class="footer">
        &copy; 2026 UniGig+- | Campus Part-Time Job Platform
    </div>

    <script>
        function confirmMarkPaid(paymentId) {
            return confirm("Mark payment " + paymentId + " as PAID?");
        }
    </script>

</body>
</html>