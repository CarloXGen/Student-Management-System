<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Academic Transcript | SmartFee</title>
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
            background: linear-gradient(180deg, #1e293b 0%, #0b0f19 100%);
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
            background: linear-gradient(90deg, #6366f1 0%, #4f46e5 100%);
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
            <li><a href="${pageContext.request.contextPath}/student/dashboard">Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/student/academics" class="active">Academics</a></li>
            <li class="mt-4"><a href="${pageContext.request.contextPath}/logout" class="text-danger">Logout</a></li>
        </ul>
    </div>

    <div class="main-content">
        <h1 class="fw-bold text-dark mb-4">Academic Record & Transcript</h1>

        <div class="row g-4">
            <!-- ATTENDANCE RECORDS -->
            <div class="col-md-6">
                <div class="card p-0 overflow-hidden">
                    <div class="p-4 border-bottom bg-light">
                        <h4 class="fw-bold mb-0">Attendance History Logs</h4>
                    </div>
                    <div class="table-responsive" style="max-height: 500px; overflow-y: auto;">
                        <table class="table table-hover table-striped align-middle mb-0">
                            <thead class="table-dark">
                                <tr>
                                    <th class="ps-4">Date</th>
                                    <th>Course Code</th>
                                    <th>Status</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="a" items="${attendance}">
                                    <tr>
                                        <td class="ps-4 fw-bold"><fmt:formatDate value="${a.date}" pattern="dd-MM-yyyy"/></td>
                                        <td>${a.course.courseCode}</td>
                                        <td>
                                            <span class="badge bg-${a.status == 'Present' ? 'success' : 'danger'}">
                                                ${a.status}
                                            </span>
                                        </td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty attendance}">
                                    <tr>
                                        <td colspan="3" class="text-center py-4 text-muted">No attendance logs logged.</td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <!-- GRADES / MARKS -->
            <div class="col-md-6">
                <div class="card p-0 overflow-hidden">
                    <div class="p-4 border-bottom bg-light">
                        <h4 class="fw-bold mb-0">Exam Grades & Marks</h4>
                    </div>
                    <div class="table-responsive" style="max-height: 500px; overflow-y: auto;">
                        <table class="table table-hover table-striped align-middle mb-0">
                            <thead class="table-dark">
                                <tr>
                                    <th class="ps-4">Course</th>
                                    <th>Assessment</th>
                                    <th>Obtained / Max</th>
                                    <th>Percentage</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="m" items="${marks}">
                                    <tr>
                                        <td class="ps-4 fw-bold">
                                            ${m.course.courseCode}
                                            <div class="text-muted small fw-normal">${m.course.courseName}</div>
                                        </td>
                                        <td>${m.examName}</td>
                                        <td>${m.marksObtained} / ${m.maxMarks}</td>
                                        <td>
                                            <span class="fw-bold text-primary">
                                                <fmt:formatNumber value="${(m.marksObtained / m.maxMarks) * 100}" maxFractionDigits="1"/>%
                                            </span>
                                        </td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty marks}">
                                    <tr>
                                        <td colspan="4" class="text-center py-4 text-muted">No marks entries recorded.</td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
