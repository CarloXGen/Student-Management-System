<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Process Payment | SmartFee</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Plus Jakarta Sans', sans-serif;
            background-color: #f4f6f9;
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
            max-width: 500px;
            text-align: center;
        }
        .loader {
            border: 4px solid #f3f3f3;
            border-top: 4px solid #3b82f6;
            border-radius: 50%;
            width: 40px;
            height: 40px;
            animation: spin 1s linear infinite;
            margin: 20px auto;
        }
        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }
    </style>
    <script src="https://checkout.razorpay.com/v1/checkout.js"></script>
</head>
<body>

    <div class="card">
        <h3 class="fw-bold mb-2">Connecting to Razorpay</h3>
        <p class="text-muted">Please do not close this window or refresh the page.</p>
        
        <div class="loader"></div>

        <div class="my-4">
            <h4 class="fw-bold text-primary">₹ ${fee.amount}</h4>
            <p class="small text-muted mb-0">Fee Invoice Reference: ${fee.feeId}</p>
        </div>

        <button id="pay-btn" class="btn btn-primary w-100 py-2">Open Checkout Window</button>

        <form id="verify-form" action="${pageContext.request.contextPath}/payment/verify" method="post" style="display:none;">
            <input type="hidden" name="razorpay_payment_id" id="razorpay_payment_id" />
            <input type="hidden" name="razorpay_order_id" id="razorpay_order_id" />
            <input type="hidden" name="razorpay_signature" id="razorpay_signature" />
            <input type="hidden" name="feeId" value="${fee.feeId}" />
        </form>
    </div>

    <script>
        var options = {
            "key": "${razorpayKey}",
            "amount": "${amountPaise}",
            "currency": "INR",
            "name": "SmartFee System",
            "description": "Student Tuition Fee Payment",
            "order_id": "${orderId}",
            "handler": function (response){
                document.getElementById('razorpay_payment_id').value = response.razorpay_payment_id;
                document.getElementById('razorpay_order_id').value = response.razorpay_order_id;
                document.getElementById('razorpay_signature').value = response.razorpay_signature;
                document.getElementById('verify-form').submit();
            },
            "prefill": {
                "name": "${studentName}",
                "contact": "${studentContact}",
                "email": "student@gmail.com"
            },
            "theme": {
                "color": "#4f46e5"
            }
        };

        var rzp1 = new Razorpay(options);

        document.getElementById('pay-btn').onclick = function(e){
            rzp1.open();
            e.preventDefault();
        }

        // Auto trigger Razorpay checkout window on page load
        window.onload = function() {
            rzp1.open();
        }
    </script>
</body>
</html>
