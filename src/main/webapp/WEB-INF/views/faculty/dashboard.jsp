<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Faculty Dashboard | SmartFee</title>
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
            background: linear-gradient(180deg, #1e293b 0%, #0c1322 100%);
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
            background: linear-gradient(90deg, #0ea5e9 0%, #2563eb 100%);
        }
        .main-content {
            margin-left: 260px;
            flex-grow: 1;
            padding: 40px;
        }
        .card {
            background: #fff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05);
            padding: 24px;
            margin-bottom: 32px;
        }
        .profile-avatar {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            object-fit: cover;
            border: 3px solid #e2e8f0;
            margin-bottom: 16px;
        }
    </style>
</head>
<body>

    <div class="sidebar">
        <div class="brand">SmartFee 💰</div>
        <ul class="sidebar-menu">
            <li><a href="${pageContext.request.contextPath}/faculty/dashboard" class="active">Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/faculty/attendance">Attendance</a></li>
            <li><a href="${pageContext.request.contextPath}/faculty/marks">Grades & Marks</a></li>
            <li class="mt-4"><a href="${pageContext.request.contextPath}/logout" class="text-danger">Logout</a></li>
        </ul>
    </div>

    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h1 class="fw-bold text-dark">Faculty Portal</h1>
                <p class="text-muted">Manage classes, students, attendance and grading records</p>
            </div>
            <span class="badge bg-info text-dark px-3 py-2">Role: Faculty</span>
        </div>

        <div class="row g-4">
            <div class="col-md-8">
                <!-- PROFILE CARD -->
                <div class="card d-flex flex-row align-items-center gap-4">
                    <div>
                        <c:choose>
                            <c:when test="${not empty faculty.photoUrl}">
                                <img src="${faculty.photoUrl}" class="profile-avatar" alt="Avatar" />
                            </c:when>
                            <c:otherwise>
                                <img src="https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_1280.png" class="profile-avatar" alt="Avatar" />
                            </c:otherwise>
                        </c:choose>
                    </div>
                    <div>
                        <h3 class="fw-bold mb-1">${faculty.name}</h3>
                        <p class="text-primary mb-2 fw-semibold">${faculty.department} Department</p>
                        <p class="text-muted mb-1">Email: ${faculty.email}</p>
                        <p class="text-muted mb-0">Contact: ${faculty.contact}</p>
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card bg-primary text-white text-center">
                    <h5>Registered Courses</h5>
                    <h2 class="display-5 fw-bold mt-2">${coursesCount}</h2>
                </div>
            </div>
        </div>

        <div class="row mt-4">
            <div class="col-md-12">
                <div class="card">
                    <h4 class="fw-bold mb-3">Quick Navigation Tools</h4>
                    <div class="d-flex gap-3">
                        <a href="${pageContext.request.contextPath}/faculty/attendance" class="btn btn-primary px-4 py-2">Mark Class Attendance</a>
                        <a href="${pageContext.request.contextPath}/faculty/marks" class="btn btn-outline-primary px-4 py-2">Enter Exam Marks</a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
