<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Student Dashboard | SmartFee</title>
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
            <li><a href="${pageContext.request.contextPath}/student/dashboard" class="active">Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/student/academics">Academics</a></li>
            <li class="mt-4"><a href="${pageContext.request.contextPath}/logout" class="text-danger">Logout</a></li>
        </ul>
    </div>

    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h1 class="fw-bold text-dark">Welcome back, ${sessionScope.displayName}</h1>
                <p class="text-muted">Access profiles, academic progress, and manage online fee payments</p>
            </div>
            <span class="badge bg-primary px-3 py-2">Role: Student</span>
        </div>

        <c:if test="${param.success == 'photo'}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                Profile photo updated successfully on Cloudinary!
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <div class="row g-4">
            <div class="col-md-7">
                <!-- PROFILE CARD -->
                <div class="card d-flex flex-row align-items-center gap-4">
                    <div class="text-center">
                        <c:choose>
                            <c:when test="${not empty student.photoUrl}">
                                <img src="${student.photoUrl}" class="profile-avatar" alt="Avatar" />
                            </c:when>
                            <c:otherwise>
                                <img src="https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_1280.png" class="profile-avatar" alt="Avatar" />
                            </c:otherwise>
                        </c:choose>
                        
                        <form action="${pageContext.request.contextPath}/student/uploadPhoto" method="post" enctype="multipart/form-data">
                            <label class="btn btn-outline-secondary btn-sm px-2 py-1" style="font-size: 11px;">
                                Change Photo
                                <input type="file" name="photo" accept="image/*" style="display: none;" onchange="this.form.submit()" />
                            </label>
                        </form>
                    </div>
                    <div>
                        <h3 class="fw-bold mb-1">${student.name}</h3>
                        <p class="text-muted mb-2">Enrollment: <code class="fw-bold text-primary">${student.enrollmentNo}</code></p>
                        <p class="text-muted mb-1">Class / Semester: Semester ${student.sem} (Div ${student.division})</p>
                        <p class="text-muted mb-0">Contact: ${student.contact}</p>
                    </div>
                </div>
            </div>

            <div class="col-md-5">
                <div class="row g-3">
                    <div class="col-6">
                        <div class="card text-center bg-white border border-info">
                            <h6 class="text-muted">Attendance</h6>
                            <h2 class="fw-bold text-info">${attendancePercentage}%</h2>
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="card text-center bg-white border border-danger">
                            <h6 class="text-muted">Pending Fees</h6>
                            <h2 class="fw-bold text-danger">₹ ${pendingAmount}</h2>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- FEE INVOICES -->
        <div class="card p-0 overflow-hidden mt-4">
            <div class="p-4 border-bottom">
                <h4 class="fw-bold mb-0">Fee Invoice Directory</h4>
            </div>
            <div class="table-responsive">
                <table class="table table-hover table-striped align-middle mb-0">
                    <thead class="table-dark">
                        <tr>
                            <th class="ps-4">Invoice ID</th>
                            <th>Amount</th>
                            <th>Due Date</th>
                            <th>Status</th>
                            <th>Receipt Reference</th>
                            <th class="text-end pe-4">Payment Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="f" items="${fees}">
                            <tr>
                                <td class="ps-4 fw-bold">${f.feeId}</td>
                                <td>₹ ${f.amount}</td>
                                <td><fmt:formatDate value="${f.dueDate}" pattern="dd-MM-yyyy"/></td>
                                <td>
                                    <span class="badge bg-${f.status == 'paid' ? 'success' : 'warning'}">
                                        ${f.status}
                                    </span>
                                </td>
                                <td><code class="text-secondary">${f.receiptNo}</code></td>
                                <td class="text-end pe-4">
                                    <c:choose>
                                        <c:when test="${f.status == 'pending'}">
                                            <a href="${pageContext.request.contextPath}/payment/pay?feeId=${f.feeId}" class="btn btn-primary btn-sm px-4">Pay Online 💳</a>
                                        </c:when>
                                        <c:otherwise>
                                            <a href="${pageContext.request.contextPath}/payment/viewReceipt?feeId=${f.feeId}" class="btn btn-outline-secondary btn-sm px-3">Download Receipt 📄</a>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty fees}">
                            <tr>
                                <td colspan="6" class="text-center py-4 text-muted">No fee invoices assigned.</td>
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
