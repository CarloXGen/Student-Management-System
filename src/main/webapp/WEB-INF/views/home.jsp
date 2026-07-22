<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<html>
<head>
    <title>SmartFee</title>

    <!-- ✅ Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body>

<!-- 🔔 REMINDER ALERT -->
<c:if test="${not empty reminders}">
    <div class="alert alert-warning mt-3">
        <strong>🔔 Fee Reminders:</strong>
        <ul>
            <c:forEach var="r" items="${reminders}">
                <li>${r}</li>
            </c:forEach>
        </ul>
    </div>
</c:if>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container-fluid">

        <a class="navbar-brand" href="#">SmartFee 💰</a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">
           <ul class="navbar-nav ms-auto">

    <li class="nav-item">
        <a class="nav-link active" href="/">Home</a>
    </li>

    <li class="nav-item">
        <a class="nav-link" href="#students">Students</a>
    </li>

    <li class="nav-item">
        <a class="nav-link" href="#fees">Fees</a>
    </li>

    <c:if test="${sessionScope.role == 'student'}">
    <li class="nav-item">
        <a class="nav-link" href="payment.xhtml">Payment</a>
    </li>
</c:if>

    <li class="nav-item">
        <a class="nav-link text-danger" href="logout">Logout</a>
    </li>
    <li class="nav-item">
    <a class="nav-link" href="paymentHistory.xhtml">History</a>
</li>

			</ul>
        </div>

    </div>
</nav>



<div class="container mt-4">

    <!-- ✅ SUCCESS MESSAGES -->
    <c:if test="${param.success == 'student'}">
        <div class="alert alert-success">Student Added Successfully ✅</div>
    </c:if>

    <c:if test="${param.success == 'fee'}">
        <div class="alert alert-success">Fee Added Successfully 💰</div>
    </c:if>

    <c:if test="${param.success == 'delete'}">
        <div class="alert alert-danger">Student Deleted ❌</div>
    </c:if>

    <c:if test="${param.success == 'update'}">
        <div class="alert alert-info">Student Updated ✏️</div>
    </c:if>
    
    <div class="row text-center mb-4">

    <div class="col-md-3">
        <div class="card bg-primary text-white">
            <div class="card-body">
                <h5>Total Students</h5>
                <h3>${totalStudents}</h3>
            </div>
        </div>
    </div>

    <div class="col-md-3">
        <div class="card bg-success text-white">
            <div class="card-body">
                <h5>Paid Fees</h5>
                <h3>${paidFees}</h3>
            </div>
        </div>
    </div>

    <div class="col-md-3">
        <div class="card bg-warning text-dark">
            <div class="card-body">
                <h5>Pending Fees</h5>
                <h3>${pendingFees}</h3>
            </div>
        </div>
    </div>

    <div class="col-md-3">
        <div class="card bg-dark text-white">
            <div class="card-body">
                <h5>Total Fees</h5>
                <h3>${totalFees}</h3>
            </div>
        </div>
    </div>

</div>

	

    <!-- 🔍 SEARCH -->
    <h3>Search Student 🔍</h3>
    <form action="search" method="get" class="row g-2 mb-3">
        <div class="col-md-4">
            <input type="text" name="enrollmentNo" class="form-control" placeholder="Enter Enrollment No"/>
        </div>
        <div class="col-md-2">
            <button class="btn btn-primary">Search</button>
        </div>
    </form>
<c:if test="${sessionScope.role == 'admin'}">
    <!-- ➕ ADD STUDENT -->
    <h3>Add Student ➕</h3>

    <form action="addStudent" method="post" class="row g-3">

        <div class="col-md-4">
            <input type="text" name="enrollmentNo" class="form-control" placeholder="Enrollment No" required>
        </div>

        <div class="col-md-4">
            <input type="text" name="name" class="form-control" placeholder="Name" required>
        </div>

        <div class="col-md-4">
            <input type="text" name="division" class="form-control" placeholder="Division" required>
        </div>

        <div class="col-md-4">
            <input type="number" name="sem" class="form-control" placeholder="Semester" min="1" max="8" required>
        </div>

        <div class="col-md-4">
            <input type="text" name="contact" class="form-control" placeholder="Contact" pattern="[0-9]{10}" required title="Enter 10 digit number">
        </div>

        <div class="col-12">
            <button class="btn btn-success">Add Student</button>
        </div>

    </form>

    <hr>

    <!-- 💰 ADD FEE -->
    <h3>Add Fee 💰</h3>

    <form action="addFee" method="post" class="row g-3">

        <div class="col-md-4">
            <input type="text" name="enrollmentNo" class="form-control" placeholder="Enrollment No" required>
        </div>

        <div class="col-md-4">
            <input type="number" name="amount" class="form-control" placeholder="Amount" min="1" required>
        </div>

        <div class="col-md-4">
            <input type="date" name="dueDate" class="form-control" required>
        </div>

        <div class="col-md-4">
            <select name="status" class="form-control">
                <option value="pending">Pending</option>
                <option value="paid">Paid</option>
            </select>
        </div>

        <div class="col-12">
            <button class="btn btn-success">Add Fee</button>
        </div>

    </form>

    <hr>
    </c:if>

    <!-- ❗ NO DATA MESSAGE -->
    <c:if test="${empty studentList}">
        <div class="alert alert-warning">No student found!</div>
    </c:if>
    
    <div class="alert alert-info text-center">
    <h5>Total Fee Collected 💰: ₹ ${totalAmount}</h5>
	</div>
    
    <div class="row text-center mt-3">

    <div class="col-md-6">
        <div class="alert alert-success">
            <h5>Paid Amount 💰</h5>
            <h4>₹ ${paidAmount}</h4>
        </div>
    </div>

    <div class="col-md-6">
        <div class="alert alert-warning">
            <h5>Pending Amount ⏳</h5>
            <h4>₹ ${pendingAmount}</h4>
        </div>
    </div>

</div>
    
    <!-- 📋 STUDENT TABLE -->
    <h3 id="students">Student List 📋</h3>

    <table class="table table-bordered table-striped">
        <tr>
            <th>Enrollment No</th>
            <th>Name</th>
            <th>Division</th>
            <th>Semester</th>
            <th>Contact</th>
            <c:if test="${sessionScope.role == 'admin'}">
    			<th>Action</th>
			</c:if>
        </tr>

        <c:forEach var="s" items="${studentList}">
            <tr>
                <td>${s.enrollmentNo}</td>
                <td>${s.name}</td>
                <td>${s.division}</td>
                <td>${s.sem}</td>
                <td>${s.contact}</td>
                <c:if test="${sessionScope.role == 'admin'}">
    			<td>
        			<a href="editStudent?enrollmentNo=${s.enrollmentNo}" class="btn btn-primary btn-sm">Edit</a>
        			<a href="deleteStudent?enrollmentNo=${s.enrollmentNo}"
           			class="btn btn-danger btn-sm"
           			onclick="return confirm('Are you sure?')">Delete</a>
    			</td>
				</c:if>
            </tr>
        </c:forEach>
    </table>

    <hr>


<c:set var="currentStatus" value="${param.status}" />

<div class="mb-3">

    <a href="${pageContext.request.contextPath}/"
       class="btn btn-sm ${empty currentStatus ? 'btn-dark' : 'btn-secondary'}">
        All
    </a>

    <a href="${pageContext.request.contextPath}/filterFees?status=paid"
       class="btn btn-sm ${currentStatus == 'paid' ? 'btn-dark' : 'btn-success'}">
        Paid
    </a>

    <a href="${pageContext.request.contextPath}/filterFees?status=pending"
       class="btn btn-sm ${currentStatus == 'pending' ? 'btn-dark' : 'btn-warning'}">
        Pending
    </a>

</div>
<a href="exportPdf" class="btn btn-danger mb-3">
    Download PDF 📄
</a>

<a href="exportExcel" class="btn btn-success mb-3">
    Download Excel 📊
</a>
<!-- EXISTING -->

    <!-- 💰 FEE TABLE -->
    <h3 id="fees">Fee List 💰</h3>

    <table class="table table-bordered table-striped">
        <tr>
            <th>Fee ID</th>
            <th>Enrollment No</th>
            <th>Amount</th>
            <th>Due Date</th>
            <th>Status</th>
            <th>Action</th>
        </tr>

        <c:forEach var="fee" items="${feeList}">
            <tr>
                <td>${fee.feeId}</td>
                <td>${fee.student.enrollmentNo}</td>
                <td>${fee.amount}</td>
                <td>
    				<fmt:formatDate value="${fee.dueDate}" pattern="dd-MM-yyyy"/>
				</td>
                <td>
                    <span class="badge bg-${fee.status == 'paid' ? 'success' : 'warning'}">
                        ${fee.status}
                    </span>
                </td>
               <td>

    <!-- ✅ Mark Paid -->
    <c:if test="${fee.status == 'pending'}">
        <a href="markPaid?id=${fee.feeId}" 
           class="btn btn-success btn-sm">
           Mark Paid
        </a>
    </c:if>

    <!-- ✅ View Receipt BUTTON -->
    <a href="viewReceipt?feeId=${fee.feeId}" 
       class="btn btn-info btn-sm">
       View Receipt 📄
    </a>

</td>
            </tr>
        </c:forEach>
    </table>
    
    

    <div class="card p-3" style="width: 450px; height: 400px; margin:auto; position: relative;">
    <h5 class="text-center">Fee Analytics 📊</h5>
    <div style="height: 300px;">
        <canvas id="feeChart"></canvas>
    </div>
	</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
const ctx = document.getElementById('feeChart');

new Chart(ctx, {
    type: 'pie',
    data: {
        labels: ['Paid Fees', 'Pending Fees'],
        datasets: [{
            label: 'Fee Status',
            data: [${paidFees}, ${pendingFees}],
            backgroundColor: [
                '#28a745',   // green = paid
                '#ffc107'    // yellow = pending
            ],
            borderWidth: 1
        }]
    },
    options: {
        responsive: true,
        maintainAspectRatio: false,
        plugins: {
            legend: {
                position: 'top'
            }
        }
    }
});
</script>
</body>
</html>