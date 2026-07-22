<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Fees | SmartFee</title>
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
            <li><a href="${pageContext.request.contextPath}/admin/courses">Courses</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/fees" class="active">Fees Management</a></li>
            <li class="mt-4"><a href="${pageContext.request.contextPath}/logout" class="text-danger">Logout</a></li>
        </ul>
    </div>

    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h1 class="fw-bold text-dark">Fees Management</h1>
                <p class="text-muted">Generate fee structures, approve payments and export financial data</p>
            </div>
            <div class="d-flex gap-2">
                <a href="${pageContext.request.contextPath}/admin/exportPdf" class="btn btn-danger px-3">Download PDF 📄</a>
                <a href="${pageContext.request.contextPath}/admin/exportExcel" class="btn btn-success px-3">Download Excel 📊</a>
            </div>
        </div>

        <c:if test="${param.success == 'add'}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                Fee record assigned and email notification sent to student.
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        <c:if test="${param.success == 'approve'}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                Payment approved and verified. Receipts generated.
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        <c:if test="${param.error == 'student_not_found'}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                Error: Enrollment No not found in directory.
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <!-- ASSIGN FEE CARD -->
        <div class="card">
            <h4 class="fw-bold mb-3">Assign Fee Invoice</h4>
            <form action="${pageContext.request.contextPath}/admin/addFee" method="post" class="row g-3">
                <div class="col-md-3">
                    <label class="form-label">Student Enrollment No</label>
                    <input type="text" name="enrollmentNo" class="form-control" placeholder="e.g. EN1001" required>
                </div>
                <div class="col-md-3">
                    <label class="form-label">Amount (₹)</label>
                    <input type="number" name="amount" class="form-control" placeholder="e.g. 5000" min="1" required>
                </div>
                <div class="col-md-3">
                    <label class="form-label">Due Date</label>
                    <input type="date" name="dueDate" class="form-control" required>
                </div>
                <div class="col-md-3">
                    <label class="form-label">Initial Status</label>
                    <select name="status" class="form-select">
                        <option value="pending">Pending</option>
                        <option value="paid">Paid</option>
                    </select>
                </div>
                <div class="col-12 mt-4">
                    <button class="btn btn-success px-4">Generate Invoice</button>
                </div>
            </form>
        </div>

        <!-- FILTERS -->
        <div class="mb-3 d-flex gap-2">
            <a href="${pageContext.request.contextPath}/admin/fees" class="btn btn-sm ${empty selectedStatus || selectedStatus == 'all' ? 'btn-dark' : 'btn-outline-dark'} px-3">All</a>
            <a href="${pageContext.request.contextPath}/admin/fees?status=paid" class="btn btn-sm ${selectedStatus == 'paid' ? 'btn-success' : 'btn-outline-success'} px-3">Paid</a>
            <a href="${pageContext.request.contextPath}/admin/fees?status=pending" class="btn btn-sm ${selectedStatus == 'pending' ? 'btn-warning' : 'btn-outline-warning'} px-3">Pending</a>
        </div>

        <!-- FEES TABLE -->
        <div class="card p-0 overflow-hidden">
            <div class="table-responsive">
                <table class="table table-hover table-striped align-middle mb-0">
                    <thead class="table-dark">
                        <tr>
                            <th class="ps-4">Fee ID</th>
                            <th>Enrollment No</th>
                            <th>Student Name</th>
                            <th>Amount</th>
                            <th>Due Date</th>
                            <th>Status</th>
                            <th>Receipt Reference</th>
                            <th class="text-end pe-4">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="f" items="${fees}">
                            <tr>
                                <td class="ps-4 fw-bold">${f.feeId}</td>
                                <td>${f.student.enrollmentNo}</td>
                                <td>${f.student.name}</td>
                                <td>₹ ${f.amount}</td>
                                <td><fmt:formatDate value="${f.dueDate}" pattern="dd-MM-yyyy"/></td>
                                <td>
                                    <span class="badge bg-${f.status == 'paid' ? 'success' : 'warning'}">
                                        ${f.status}
                                    </span>
                                </td>
                                <td><code class="text-secondary">${f.receiptNo}</code></td>
                                <td class="text-end pe-4">
                                    <c:if test="${f.status == 'pending'}">
                                        <a href="${pageContext.request.contextPath}/admin/approvePayment?id=${f.feeId}" class="btn btn-success btn-sm px-3 me-2">Approve</a>
                                    </c:if>
                                    <c:choose>
                                        <c:when test="${not empty f.receiptNo}">
                                            <a href="${pageContext.request.contextPath}/payment/viewReceipt?feeId=${f.feeId}" class="btn btn-info btn-sm px-3 text-white">Download Receipt 📄</a>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="text-muted small">No Receipt</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty fees}">
                            <tr>
                                <td colspan="8" class="text-center py-4 text-muted">No fee invoices found.</td>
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
