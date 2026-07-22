<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Student</title>

    <!-- ✅ Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">

    <div class="row justify-content-center">
        <div class="col-md-6">

            <div class="card shadow">
                <div class="card-body">

                    <h3 class="text-center mb-4">Update Student ✏️</h3>

                    <form action="updateStudent" method="post">

                        <div class="mb-3">
                            <label>Enrollment No</label>
                            <input name="enrollmentNo" value="${student.enrollmentNo}" class="form-control" readonly />
                        </div>

                        <div class="mb-3">
                            <label>Name</label>
                            <input name="name" value="${student.name}" class="form-control" />
                        </div>

                        <div class="mb-3">
                            <label>Division</label>
                            <input name="division" value="${student.division}" class="form-control" />
                        </div>

                        <div class="mb-3">
                            <label>Semester</label>
                            <input name="sem" value="${student.sem}" class="form-control" />
                        </div>

                        <div class="mb-3">
                            <label>Contact</label>
                            <input name="contact" value="${student.contact}" class="form-control" />
                        </div>

                        <div class="d-flex justify-content-between">
                            <a href="${pageContext.request.contextPath}/" class="btn btn-secondary">⬅ Back</a>
                            <button type="submit" class="btn btn-primary">Update</button>
                        </div>

                    </form>

                </div>
            </div>

        </div>
    </div>

</div>

</body>
</html>