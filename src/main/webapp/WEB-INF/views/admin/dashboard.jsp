<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard | SmartFee</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Plus Jakarta Sans', sans-serif;
            background-color: #f4f6f9;
            color: #333;
            margin: 0;
            display: flex;
        }
        .sidebar {
            width: 260px;
            background: linear-gradient(180deg, #1e293b 0%, #0f172a 100%);
            min-height: 100vh;
            padding: 24px;
            color: #fff;
            position: fixed;
        }
        .sidebar .brand {
            font-size: 22px;
            font-weight: 700;
            margin-bottom: 40px;
            display: flex;
            align-items: center;
            gap: 10px;
            background: linear-gradient(to right, #38bdf8, #818cf8);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        .sidebar-menu {
            list-style: none;
            padding: 0;
            margin: 0;
        }
        .sidebar-menu li {
            margin-bottom: 8px;
        }
        .sidebar-menu a {
            color: #94a3b8;
            text-decoration: none;
            padding: 12px 16px;
            display: flex;
            align-items: center;
            gap: 12px;
            border-radius: 8px;
            font-weight: 500;
            transition: all 0.3s ease;
        }
        .sidebar-menu a:hover, .sidebar-menu a.active {
            background-color: rgba(255, 255, 255, 0.05);
            color: #fff;
        }
        .sidebar-menu a.active {
            background: linear-gradient(90deg, #4f46e5 0%, #6366f1 100%);
        }
        .main-content {
            margin-left: 260px;
            flex-grow: 1;
            padding: 40px;
        }
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 32px;
        }
        .header h1 {
            font-size: 28px;
            font-weight: 700;
            color: #0f172a;
        }
        .stat-card {
            background: #fff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 24px;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05);
            transition: transform 0.3s ease;
        }
        .stat-card:hover {
            transform: translateY(-4px);
        }
        .stat-card h5 {
            color: #64748b;
            font-size: 14px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 12px;
        }
        .stat-card h3 {
            font-size: 32px;
            font-weight: 700;
            color: #0f172a;
            margin: 0;
        }
        .chart-container {
            background: #fff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 24px;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05);
            margin-top: 32px;
        }
    </style>
</head>
<body>

    <div class="sidebar">
        <div class="brand">SmartFee 💰</div>
        <ul class="sidebar-menu">
            <li><a href="${pageContext.request.contextPath}/admin/dashboard" class="active">Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/students">Students</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/faculty">Faculty</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/courses">Courses</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/fees">Fees Management</a></li>
            <li class="mt-4"><a href="${pageContext.request.contextPath}/logout" class="text-danger">Logout</a></li>
        </ul>
    </div>

    <div class="main-content">
        <div class="header">
            <div>
                <h1>Dashboard Overview</h1>
                <p class="text-muted">Welcome to the SmartFee Administrative Portal</p>
            </div>
            <div class="d-flex align-items-center gap-3">
                <span class="badge bg-primary px-3 py-2">Role: Admin</span>
            </div>
        </div>

        <div class="row g-4">
            <div class="col-md-3">
                <div class="stat-card">
                    <h5>Total Students</h5>
                    <h3>${totalStudents}</h3>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-card">
                    <h5>Total Faculty</h5>
                    <h3>${totalFaculty}</h3>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-card">
                    <h5>Active Courses</h5>
                    <h3>${totalCourses}</h3>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-card">
                    <h5>Total Invoices</h5>
                    <h3>${totalFeesCount}</h3>
                </div>
            </div>
        </div>

        <div class="row mt-4 g-4">
            <div class="col-md-6">
                <div class="stat-card" style="background: linear-gradient(135deg, #10b981 0%, #059669 100%); color: #fff;">
                    <h5 style="color: #a7f3d0;">Total Paid Collections</h5>
                    <h3 style="color: #fff;">₹ ${paidAmount}</h3>
                    <p class="mb-0 mt-2" style="font-size: 14px; opacity: 0.9;">Total invoices cleared: ${paidFeesCount}</p>
                </div>
            </div>
            <div class="col-md-6">
                <div class="stat-card" style="background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%); color: #fff;">
                    <h5 style="color: #fef3c7;">Total Pending Receivables</h5>
                    <h3 style="color: #fff;">₹ ${pendingAmount}</h3>
                    <p class="mb-0 mt-2" style="font-size: 14px; opacity: 0.9;">Pending invoice count: ${pendingFeesCount}</p>
                </div>
            </div>
        </div>

        <div class="chart-container" style="max-width: 500px; margin: 32px auto 0 auto;">
            <h5 class="text-center mb-4">Fee Analytics 📊</h5>
            <div style="height: 280px; position: relative;">
                <canvas id="analyticsChart"></canvas>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script>
        const ctx = document.getElementById('analyticsChart').getContext('2d');
        new Chart(ctx, {
            type: 'doughnut',
            data: {
                labels: ['Paid Fees (₹)', 'Pending Fees (₹)'],
                datasets: [{
                    data: [${paidAmount}, ${pendingAmount}],
                    backgroundColor: ['#10b981', '#f59e0b'],
                    borderWidth: 0
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: {
                        position: 'bottom',
                        labels: {
                            font: {
                                family: 'Plus Jakarta Sans'
                            }
                        }
                    }
                }
            }
        });
    </script>
</body>
</html>
