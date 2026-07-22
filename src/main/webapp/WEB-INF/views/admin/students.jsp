<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Students | SmartFee</title>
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
        .student-avatar {
            width: 48px;
            height: 48px;
            border-radius: 50%;
            object-fit: cover;
            border: 2px solid #e2e8f0;
        }
    </style>
</head>
<body>

    <div class="sidebar">
        <div class="brand">SmartFee 💰</div>
        <ul class="sidebar-menu">
            <li><a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/students" class="active">Students</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/faculty">Faculty</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/courses">Courses</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/fees">Fees Management</a></li>
            <li class="mt-4"><a href="${pageContext.request.contextPath}/logout" class="text-danger">Logout</a></li>
        </ul>
    </div>

    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h1 class="fw-bold text-dark">Student Directory</h1>
                <p class="text-muted">Manage system students and registrations</p>
            </div>
        </div>

        <c:if test="${param.success == 'add'}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                Student added successfully! Profile photo saved.
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        <c:if test="${param.success == 'update'}">
            <div class="alert alert-info alert-dismissible fade show" role="alert">
                Student updated successfully.
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        <c:if test="${param.success == 'delete'}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                Student profile deleted.
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <!-- ADD STUDENT CARD -->
        <div class="card">
            <h4 class="fw-bold mb-3">Add Student Record</h4>
            <form action="${pageContext.request.contextPath}/admin/addStudent" method="post" enctype="multipart/form-data" class="row g-3">
                <div class="col-md-3">
                    <label class="form-label">Enrollment No</label>
                    <input type="text" name="enrollmentNo" class="form-control" placeholder="e.g. EN1001" required>
                </div>
                <div class="col-md-3">
                    <label class="form-label">Full Name</label>
                    <input type="text" name="name" class="form-control" placeholder="Student Name" required>
                </div>
                <div class="col-md-2">
                    <label class="form-label">Division</label>
                    <input type="text" name="division" class="form-control" placeholder="A, B, C..." required>
                </div>
                <div class="col-md-2">
                    <label class="form-label">Semester</label>
                    <input type="number" name="sem" class="form-control" placeholder="1-8" min="1" max="8" required>
                </div>
                <div class="col-md-3">
                    <label class="form-label">Contact</label>
                    <input type="text" name="contact" class="form-control" placeholder="10-digit number" pattern="[0-9]{10}" required>
                </div>
                <div class="col-md-3">
                    <label class="form-label">Profile Photo (Cloudinary)</label>
                    <input type="file" name="photo" class="form-control" accept="image/*">
                </div>
                <div class="col-12 mt-4">
                    <button class="btn btn-success px-4">Register Student</button>
                </div>
            </form>
        </div>

        <!-- SEARCH BAR -->
        <div class="card p-3">
            <form action="${pageContext.request.contextPath}/admin/students" method="get" class="row g-2 align-items-center">
                <div class="col-md-8">
                    <input type="text" name="search" value="${searchQuery}" class="form-control" placeholder="Search by Enrollment No or Name..." />
                </div>
                <div class="col-md-4">
                    <button class="btn btn-primary px-4">Search Directory</button>
                    <a href="${pageContext.request.contextPath}/admin/students" class="btn btn-outline-secondary px-3">Clear</a>
                </div>
            </form>
        </div>

        <!-- STUDENTS TABLE -->
        <div class="card p-0 overflow-hidden">
            <div class="table-responsive">
                <table class="table table-hover table-striped align-middle mb-0">
                    <thead class="table-dark">
                        <tr>
                            <th class="ps-4">Photo</th>
                            <th>Enrollment No</th>
                            <th>Name</th>
                            <th>Division</th>
                            <th>Semester</th>
                            <th>Contact</th>
                            <th class="text-end pe-4">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="s" items="${students}">
                            <tr>
                                <td class="ps-4">
                                    <c:choose>
                                        <c:when test="${not empty s.photoUrl}">
                                            <img src="${s.photoUrl}" class="student-avatar" alt="Avatar" />
                                        </c:when>
                                        <c:otherwise>
                                            <img src="https://res.cloudinary.com/dcdxmszpa/image/upload/v1700000000/default-avatar.png" class="student-avatar" alt="Default Avatar" onerror="this.src='https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_1280.png'" />
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="fw-bold">${s.enrollmentNo}</td>
                                <td>${s.name}</td>
                                <td><span class="badge bg-secondary">${s.division}</span></td>
                                <td>Semester ${s.sem}</td>
                                <td>${s.contact}</td>
                                <td class="text-end pe-4">
                                    <a href="${pageContext.request.contextPath}/admin/editStudent?enrollmentNo=${s.enrollmentNo}" class="btn btn-primary btn-sm px-3 me-2">Edit</a>
                                    <a href="${pageContext.request.contextPath}/admin/deleteStudent?enrollmentNo=${s.enrollmentNo}" class="btn btn-danger btn-sm px-3" onclick="return confirm('Delete student registration?')">Delete</a>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty students}">
                            <tr>
                                <td colspan="7" class="text-center py-4 text-muted">No student records found.</td>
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
