<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Courses | SmartFee</title>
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
        .card {
            background: #fff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05);
            padding: 24px;
            margin-bottom: 32px;
        }
    </style>
</head>
<body>

    <div class="sidebar">
        <div class="brand">SmartFee 💰</div>
        <ul class="sidebar-menu">
            <li><a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/students">Students</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/faculty">Faculty</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/courses" class="active">Courses</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/fees">Fees Management</a></li>
            <li class="mt-4"><a href="${pageContext.request.contextPath}/logout" class="text-danger">Logout</a></li>
        </ul>
    </div>

    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h1 class="fw-bold text-dark">Course Curriculum</h1>
                <p class="text-muted">Manage academic courses and semesters</p>
            </div>
        </div>

        <c:if test="${param.success == 'add'}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                Course registered successfully.
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        <c:if test="${param.success == 'delete'}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                Course removed from registry.
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <!-- ADD COURSE CARD -->
        <div class="card">
            <h4 class="fw-bold mb-3">Add Course</h4>
            <form action="${pageContext.request.contextPath}/admin/addCourse" method="post" class="row g-3">
                <div class="col-md-5">
                    <label class="form-label">Course Name</label>
                    <input type="text" name="courseName" class="form-control" placeholder="e.g. Object Oriented Programming" required>
                </div>
                <div class="col-md-4">
                    <label class="form-label">Course Code</label>
                    <input type="text" name="courseCode" class="form-control" placeholder="e.g. CS-302" required>
                </div>
                <div class="col-md-3">
                    <label class="form-label">Semester</label>
                    <input type="number" name="sem" class="form-control" placeholder="1-8" min="1" max="8" required>
                </div>
                <div class="col-12 mt-4">
                    <button class="btn btn-success px-4">Register Course</button>
                </div>
            </form>
        </div>

        <!-- COURSES TABLE -->
        <div class="card p-0 overflow-hidden">
            <div class="table-responsive">
                <table class="table table-hover table-striped align-middle mb-0">
                    <thead class="table-dark">
                        <tr>
                            <th class="ps-4">ID</th>
                            <th>Course Code</th>
                            <th>Course Name</th>
                            <th>Semester</th>
                            <th class="text-end pe-4">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="c" items="${courses}">
                            <tr>
                                <td class="ps-4">${c.id}</td>
                                <td class="fw-bold">${c.courseCode}</td>
                                <td>${c.courseName}</td>
                                <td>Semester ${c.sem}</td>
                                <td class="text-end pe-4">
                                    <a href="${pageContext.request.contextPath}/admin/deleteCourse?id=${c.id}" class="btn btn-danger btn-sm px-3" onclick="return confirm('Remove course?')">Delete</a>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty courses}">
                            <tr>
                                <td colspan="5" class="text-center py-4 text-muted">No courses configured.</td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
