<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Mark Attendance | SmartFee</title>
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
    </style>
</head>
<body>

    <div class="sidebar">
        <div class="brand">SmartFee 💰</div>
        <ul class="sidebar-menu">
            <li><a href="${pageContext.request.contextPath}/faculty/dashboard">Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/faculty/attendance" class="active">Attendance</a></li>
            <li><a href="${pageContext.request.contextPath}/faculty/marks">Grades & Marks</a></li>
            <li class="mt-4"><a href="${pageContext.request.contextPath}/logout" class="text-danger">Logout</a></li>
        </ul>
    </div>

    <div class="main-content">
        <h1 class="fw-bold text-dark mb-4">Mark Student Attendance</h1>

        <c:if test="${param.success == 'marked'}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                Attendance sheet saved successfully!
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        <c:if test="${param.error == 'save_failed'}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                Error occurred while saving attendance sheet.
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <!-- SELECTOR CARD -->
        <div class="card">
            <h4 class="fw-bold mb-3">Select Class details</h4>
            <form action="${pageContext.request.contextPath}/faculty/attendance" method="get" class="row g-3 align-items-end">
                <div class="col-md-5">
                    <label class="form-label">Course / Subject</label>
                    <select name="courseId" class="form-select" required>
                        <option value="">-- Choose Course --</option>
                        <c:forEach var="c" items="${courses}">
                            <option value="${c.id}" ${selectedCourseId == c.id ? 'selected' : ''}>${c.courseCode} - ${c.courseName}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-md-3">
                    <label class="form-label">Semester</label>
                    <select name="sem" class="form-select" required>
                        <option value="">-- Choose Sem --</option>
                        <c:forEach var="s" begin="1" end="8">
                            <option value="${s}" ${selectedSem == s ? 'selected' : ''}>Semester ${s}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-md-4">
                    <button class="btn btn-primary w-100">Load Student Roster</button>
                </div>
            </form>
        </div>

        <!-- ATTENDANCE FORM -->
        <c:if test="${not empty students}">
            <div class="card p-0 overflow-hidden">
                <form action="${pageContext.request.contextPath}/faculty/saveAttendance" method="post">
                    <input type="hidden" name="courseId" value="${selectedCourseId}" />
                    
                    <div class="p-4 border-bottom bg-light d-flex justify-content-between align-items-center">
                        <div class="d-flex align-items-center gap-3">
                            <label class="form-label fw-bold mb-0">Date of Record:</label>
                            <input type="date" name="attendanceDate" class="form-control" style="max-width: 200px;" value="<%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date()) %>" required />
                        </div>
                        <button type="submit" class="btn btn-success px-4">Submit Attendance Sheet</button>
                    </div>

                    <div class="table-responsive">
                        <table class="table table-hover table-striped align-middle mb-0">
                            <thead class="table-dark">
                                <tr>
                                    <th class="ps-4">Enrollment No</th>
                                    <th>Student Name</th>
                                    <th>Division</th>
                                    <th class="text-center">Status</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="student" items="${students}">
                                    <tr>
                                        <td class="ps-4 fw-bold">
                                            ${student.enrollmentNo}
                                            <input type="hidden" name="enrollmentNos" value="${student.enrollmentNo}" />
                                        </td>
                                        <td>${student.name}</td>
                                        <td>${student.division}</td>
                                        <td class="text-center">
                                            <div class="d-inline-flex gap-4">
                                                <div class="form-check">
                                                    <input class="form-check-input" type="radio" name="statuses_temp_${student.enrollmentNo}" value="Present" checked onchange="document.getElementById('status_${student.enrollmentNo}').value = 'Present'">
                                                    <label class="form-check-label text-success fw-bold">Present</label>
                                                </div>
                                                <div class="form-check">
                                                    <input class="form-check-input" type="radio" name="statuses_temp_${student.enrollmentNo}" value="Absent" onchange="document.getElementById('status_${student.enrollmentNo}').value = 'Absent'">
                                                    <label class="form-check-label text-danger fw-bold">Absent</label>
                                                </div>
                                            </div>
                                            <input type="hidden" id="status_${student.enrollmentNo}" name="statuses" value="Present" />
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </form>
            </div>
        </c:if>
        
        <c:if test="${empty students && not empty selectedSem}">
            <div class="alert alert-warning">No students registered in Semester ${selectedSem}.</div>
        </c:if>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
