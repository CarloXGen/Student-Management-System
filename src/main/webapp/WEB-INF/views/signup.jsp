<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Signup | SmartFee</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Plus Jakarta Sans', sans-serif;
            background: linear-gradient(135deg, #0f172a 0%, #1e293b 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 0;
        }
        .card {
            background: rgba(255, 255, 255, 0.08);
            border: 1px solid rgba(255, 255, 255, 0.12);
            backdrop-filter: blur(16px);
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.3);
            padding: 40px;
            width: 100%;
            max-width: 450px;
            color: #fff;
        }
        .form-control, .form-select {
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(255, 255, 255, 0.1);
            color: #fff;
            border-radius: 10px;
            padding: 12px;
            transition: all 0.3s ease;
        }
        .form-control:focus, .form-select:focus {
            background: rgba(255, 255, 255, 0.1);
            border-color: #10b981;
            color: #fff;
            box-shadow: 0 0 0 4px rgba(16, 185, 129, 0.2);
        }
        .form-control::placeholder {
            color: #94a3b8;
        }
        .form-select option {
            background-color: #1e293b;
            color: #fff;
        }
        .btn-success {
            background: linear-gradient(90deg, #059669 0%, #10b981 100%);
            border: none;
            border-radius: 10px;
            padding: 12px;
            font-weight: 600;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }
        .btn-success:hover {
            transform: translateY(-1px);
            box-shadow: 0 10px 20px rgba(16, 185, 129, 0.3);
        }
        .login-link a {
            color: #34d399;
            text-decoration: none;
            font-weight: 600;
        }
        .login-link a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

    <div class="card">
        <div class="text-center mb-4">
            <h2 class="fw-bold">Create Account 📝</h2>
            <p class="text-muted small">Register your portal credentials</p>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-danger bg-danger text-white border-0 py-2 small text-center" role="alert">
                ${error}
            </div>
        </c:if>

        <form action="doSignup" method="post">
            <div class="mb-3">
                <label class="form-label small text-muted">Role Type</label>
                <select name="role" id="role-select" class="form-select" onchange="toggleFields()" required>
                    <option value="student">Student</option>
                    <option value="faculty">Faculty / Staff</option>
                    <option value="admin">Administrator</option>
                </select>
            </div>

            <div class="mb-3">
                <input type="text" name="username" class="form-control" placeholder="Enter Username" required>
            </div>

            <div class="mb-3">
                <input type="password" name="password" class="form-control" placeholder="Enter Password" required>
            </div>

            <!-- DYNAMIC STUDENT FIELD -->
            <div class="mb-3" id="student-field">
                <input type="text" name="enrollmentNo" id="enrollment-input" class="form-control" placeholder="Enter Enrollment No" required>
            </div>

            <!-- DYNAMIC FACULTY FIELD -->
            <div class="mb-3" id="faculty-field" style="display: none;">
                <input type="text" name="facultyId" id="faculty-input" class="form-control" placeholder="Enter Faculty ID">
            </div>

            <button type="submit" class="btn btn-success w-100 mb-3">Complete Registration</button>
            
            <p class="text-center small text-muted login-link mb-0">
                Already have an account? <a href="login">Login</a>
            </p>
        </form>
    </div>

    <script>
        function toggleFields() {
            var role = document.getElementById("role-select").value;
            var studentField = document.getElementById("student-field");
            var facultyField = document.getElementById("faculty-field");
            var enrollmentInput = document.getElementById("enrollment-input");
            var facultyInput = document.getElementById("faculty-input");

            if (role === "student") {
                studentField.style.display = "block";
                facultyField.style.display = "none";
                enrollmentInput.required = true;
                facultyInput.required = false;
            } else if (role === "faculty") {
                studentField.style.display = "none";
                facultyField.style.display = "block";
                enrollmentInput.required = false;
                facultyInput.required = true;
            } else {
                studentField.style.display = "none";
                facultyField.style.display = "none";
                enrollmentInput.required = false;
                facultyInput.required = false;
            }
        }
    </script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>