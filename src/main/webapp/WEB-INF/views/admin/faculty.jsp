<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Faculty | SmartFee</title>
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
        .faculty-avatar {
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
            <li><a href="${pageContext.request.contextPath}/admin/students">Students</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/faculty" class="active">Faculty</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/courses">Courses</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/fees">Fees Management</a></li>
            <li class="mt-4"><a href="${pageContext.request.contextPath}/logout" class="text-danger">Logout</a></li>
        </ul>
    </div>

    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h1 class="fw-bold text-dark">Faculty Directory</h1>
                <p class="text-muted">Manage department teachers and profiles</p>
            </div>
        </div>

        <c:if test="${param.success == 'add'}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                Faculty member added successfully.
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        <c:if test="${param.success == 'delete'}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                Faculty member deleted.
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <!-- ADD FACULTY CARD -->
        <div class="card">
            <h4 class="fw-bold mb-3">Add Faculty Member</h4>
            <form action="${pageContext.request.contextPath}/admin/addFaculty" method="post" enctype="multipart/form-data" class="row g-3">
                <div class="col-md-3">
                    <label class="form-label">Faculty ID</label>
                    <input type="text" name="facultyId" class="form-control" placeholder="e.g. FAC202" required>
                </div>
                <div class="col-md-3">
                    <label class="form-label">Full Name</label>
                    <input type="text" name="name" class="form-control" placeholder="Teacher Name" required>
                </div>
                <div class="col-md-3">
                    <label class="form-label">Email</label>
                    <input type="email" name="email" class="form-control" placeholder="name@college.com" required>
                </div>
                <div class="col-md-3">
                    <label class="form-label">Department</label>
                    <input type="text" name="department" class="form-control" placeholder="e.g. Computer Science" required>
                </div>
                <div class="col-md-3">
                    <label class="form-label">Contact</label>
                    <input type="text" name="contact" class="form-control" placeholder="10-digit number" pattern="[0-9]{10}" required>
                </div>
                <div class="col-md-4">
                    <label class="form-label">Profile Photo (Cloudinary)</label>
                    <input type="file" name="photo" class="form-control" accept="image/*">
                </div>
                <div class="col-12 mt-4">
                    <button class="btn btn-success px-4">Register Faculty</button>
                </div>
            </form>
        </div>

        <!-- FACULTY TABLE -->
        <div class="card p-0 overflow-hidden">
            <div class="table-responsive">
                <table class="table table-hover table-striped align-middle mb-0">
                    <thead class="table-dark">
                        <tr>
                            <th class="ps-4">Photo</th>
                            <th>Faculty ID</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Department</th>
                            <th>Contact</th>
                            <th class="text-end pe-4">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="f" items="${facultyList}">
                            <tr>
                                <td class="ps-4">
                                    <c:choose>
                                        <c:when test="${not empty f.photoUrl}">
                                            <img src="${f.photoUrl}" class="faculty-avatar" alt="Avatar" />
                                        </c:when>
                                        <c:otherwise>
                                            <img src="https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_1280.png" class="faculty-avatar" alt="Default Avatar" />
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="fw-bold">${f.facultyId}</td>
                                <td>${f.name}</td>
                                <td>${f.email}</td>
                                <td><span class="badge bg-info text-dark">${f.department}</span></td>
                                <td>${f.contact}</td>
                                <td class="text-end pe-4">
                                    <a href="${pageContext.request.contextPath}/admin/deleteFaculty?facultyId=${f.facultyId}" class="btn btn-danger btn-sm px-3" onclick="return confirm('Remove faculty registration?')">Delete</a>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty facultyList}">
                            <tr>
                                <td colspan="7" class="text-center py-4 text-muted">No faculty records found.</td>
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
