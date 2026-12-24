<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard | UniGig+-</title>
    <link rel="stylesheet" href="css/dashboard.css">
</head>
<body>

    <!-- Admin Top Navigation Bar -->
    <div class="navbar">
        <a class="brand" href="adminDashboard.html">UniGig+-</a>
        <div class="nav-right">
            <a href="adminDashboard.html">Dashboard</a>
            <a href="manageUsers.html">Users</a>
            <a href="manageJobs.html">Jobs</a>
            <a href="managePayments.html">Payments</a>
            <!-- EJB / BACKEND: point to LogoutServlet once wired -->
            <a class="login-btn" href="LogoutServlet" onclick="return confirm('Are you sure you want to log out?');">Logout</a>
        </div>
    </div>

    <!-- Main Content -->
    <div class="container">

        <!-- Welcome Banner -->
        <div class="welcome-box">
            <div class="welcome-text">
                <!-- EJB / BACKEND: replace "Admin" with logged-in user's full name -->
                <h1>Welcome back, Admin!</h1>
                <p>Monitor users, remove expired job postings, and verify student payouts across UniGig+-.</p>
            </div>
            <div class="welcome-action">
                <a class="btn" href="managePayments.html">Review Payments</a>
            </div>
        </div>

        <!-- Summary Stat Cards -->
        <div class="summary-row">
            <div class="stat-card">
                <!-- EJB / BACKEND: total users count from User bean -->
                <p class="stat-number">18</p>
                <p class="stat-label">Total Users</p>
            </div>
            <div class="stat-card">
                <!-- EJB / BACKEND: count of jobs where job_status = 'ACTIVE' -->
                <p class="stat-number">5</p>
                <p class="stat-label">Active Jobs</p>
            </div>
            <div class="stat-card">
                <!-- EJB / BACKEND: count of payments where payment_status = 'PENDING' -->
                <p class="stat-number">1</p>
                <p class="stat-label">Pending Payments</p>
            </div>
            <div class="stat-card">
                <!-- EJB / BACKEND: SUM(net_amount) where payment_status = 'PAID' -->
                <p class="stat-number">RM 228.00</p>
                <p class="stat-label">Total Paid Wages</p>
            </div>
        </div>

        <!-- Users by Role Bar Overview (maps to ChartData: label + value) -->
        <div class="panel-box">
            <div class="panel-header">
                <h2>Users by Role</h2>
                <a class="btn btn-secondary btn-small" href="manageUsers.html">Manage Users</a>
            </div>

            <!-- EJB / BACKEND: repeat .bar-row for each ChartData item -->
            <div class="bar-row">
                <div class="bar-label">Students: 13 (72%)</div>
                <div class="bar-track">
                    <div class="bar-fill" style="width: 72%;"></div>
                </div>
            </div>

            <div class="bar-row">
                <div class="bar-label">Employers: 4 (22%)</div>
                <div class="bar-track">
                    <div class="bar-fill" style="width: 22%;"></div>
                </div>
            </div>

            <div class="bar-row">
                <div class="bar-label">Admins: 1 (5%)</div>
                <div class="bar-track">
                    <div class="bar-fill" style="width: 5%;"></div>
                </div>
            </div>
        </div>

        <!-- Recent Payments Table -->
        <div class="panel-box">
            <div class="panel-header">
                <h2>Recent Payment Records</h2>
                <a class="btn btn-small" href="managePayments.html">View All</a>
            </div>

            <table class="data-table">
                <thead>
                    <tr>
                        <th>Payment ID</th>
                        <th>App ID</th>
                        <th>Hours</th>
                        <th>Gross Amount</th>
                        <th>Fee (5%)</th>
                        <th>Net Amount</th>
                        <th>Status</th>
                        <th>Date</th>
                    </tr>
                </thead>
                <tbody>
                    <!-- EJB / BACKEND: populate rows from Payment list -->
                    <tr>
                        <td>#303</td>
                        <td>#103</td>
                        <td>7.0 hrs</td>
                        <td>RM 84.00</td>
                        <td>RM 4.20</td>
                        <td>RM 79.80</td>
                        <td><span class="status-badge status-pending">PENDING</span></td>
                        <td>24 Dec 2026</td>
                    </tr>
                    <tr>
                        <td>#302</td>
                        <td>#102</td>
                        <td>10.0 hrs</td>
                        <td>RM 120.00</td>
                        <td>RM 6.00</td>
                        <td>RM 114.00</td>
                        <td><span class="status-badge status-paid">PAID</span></td>
                        <td>20 Dec 2026</td>
                    </tr>
                    <tr>
                        <td>#301</td>
                        <td>#101</td>
                        <td>10.0 hrs</td>
                        <td>RM 120.00</td>
                        <td>RM 6.00</td>
                        <td>RM 114.00</td>
                        <td><span class="status-badge status-paid">PAID</span></td>
                        <td>18 Dec 2026</td>
                    </tr>
                </tbody>
            </table>
        </div>

        <!-- Quick Actions -->
        <div class="panel-box">
            <div class="panel-header">
                <h2>Quick Actions</h2>
            </div>
            <a class="btn" href="manageUsers.html">Manage Users</a>
            <a class="btn btn-secondary" href="manageJobs.html">Manage / Delete Jobs</a>
            <a class="btn btn-secondary" href="managePayments.html">Approve Payments</a>
        </div>

    </div>

    <div class="footer">
        &copy; 2026 UniGig+- | Campus Part-Time Job Platform
    </div>

</body>
</html>