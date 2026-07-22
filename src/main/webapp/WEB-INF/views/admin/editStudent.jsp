<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Student | SmartFee</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Plus Jakarta Sans', sans-serif;
            background-color: #f4f6f9;
            color: #333;
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }
        .card {
            background: #fff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05);
            padding: 40px;
            width: 100%;
            max-width: 600px;
        }
        .avatar-preview {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            object-fit: cover;
            border: 2px solid #e2e8f0;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>

    <div class="card">
        <h3 class="fw-bold text-center mb-4">Edit Student Details</h3>
        
        <div class="text-center">
            <c:choose>
                <c:when test="${not empty student.photoUrl}">
                    <img src="${student.photoUrl}" class="avatar-preview" alt="Preview" />
                </c:when>
                <c:otherwise>
                    <img src="https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_1280.png" class="avatar-preview" alt="Preview" />
                </c:otherwise>
            </c:choose>
        </div>

        <form action="${pageContext.request.contextPath}/admin/updateStudent" method="post" enctype="multipart/form-data">
            
            <div class="mb-3">
                <label class="form-label">Enrollment No (Read Only)</label>
                <input type="text" name="enrollmentNo" value="${student.enrollmentNo}" class="form-control bg-light" readonly />
            </div>

            <div class="mb-3">
                <label class="form-label">Name</label>
                <input type="text" name="name" value="${student.name}" class="form-control" required />
            </div>

            <div class="row">
                <div class="col-md-6 mb-3">
                    <label class="form-label">Division</label>
                    <input type="text" name="division" value="${student.division}" class="form-control" required />
                </div>
                <div class="col-md-6 mb-3">
                    <label class="form-label">Semester</label>
                    <input type="number" name="sem" value="${student.sem}" class="form-control" min="1" max="8" required />
                </div>
            </div>

            <div class="mb-3">
                <label class="form-label">Contact</label>
                <input type="text" name="contact" value="${student.contact}" class="form-control" pattern="[0-9]{10}" required />
            </div>

            <div class="mb-4">
                <label class="form-label">Change Profile Photo</label>
                <input type="file" name="photo" class="form-control" accept="image/*" />
                <small class="text-muted">Leave empty to keep current photo.</small>
            </div>

            <div class="d-flex justify-content-between">
                <button type="submit" class="btn btn-primary px-4">Update Details</button>
                <a href="${pageContext.request.contextPath}/admin/students" class="btn btn-outline-secondary px-4">Cancel</a>
            </div>

        </form>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
