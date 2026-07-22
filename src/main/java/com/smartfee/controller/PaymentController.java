package com.smartfee.controller;

import java.io.FileOutputStream;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.json.JSONObject;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import com.razorpay.Order;
import com.razorpay.RazorpayClient;
import com.razorpay.Utils;
import com.smartfee.model.FeeRecord;
import com.smartfee.model.Student;
import com.smartfee.util.EmailUtil;
import com.smartfee.util.HibernateUtil;

import com.itextpdf.text.*;
import com.itextpdf.text.pdf.*;

@Controller
@RequestMapping("/payment")
public class PaymentController {

    private static final String RAZORPAY_KEY = "rzp_test_VWZZ4Jn0Rd1lpQ";
    private static final String RAZORPAY_SECRET = "gTXJvz2m0YS3mlksdynKGgr7";

    @RequestMapping("/pay")
    public String initPayment(@RequestParam("feeId") int feeId, Model model, HttpSession session) {
        String role = (String) session.getAttribute("role");
        if (!"student".equalsIgnoreCase(role)) {
            return "redirect:/login";
        }

        Session dbSession = HibernateUtil.getSessionFactory().openSession();
        FeeRecord fee = (FeeRecord) dbSession.get(FeeRecord.class, feeId);
        dbSession.close();

        if (fee == null || !"pending".equalsIgnoreCase(fee.getStatus())) {
            return "redirect:/student/dashboard?error=invalid_invoice";
        }

        try {
            // Initialize Razorpay Client
            RazorpayClient client = new RazorpayClient(RAZORPAY_KEY, RAZORPAY_SECRET);

            // Create Razorpay Order
            JSONObject orderRequest = new JSONObject();
            orderRequest.put("amount", (int) (fee.getAmount() * 100)); // amount in paise
            orderRequest.put("currency", "INR");
            orderRequest.put("receipt", "rcpt_ord_" + fee.getFeeId() + "_" + System.currentTimeMillis());

            Order order = client.orders.create(orderRequest);
            String razorpayOrderId = order.get("id");

            model.addAttribute("razorpayKey", RAZORPAY_KEY);
            model.addAttribute("amountPaise", (int) (fee.getAmount() * 100));
            model.addAttribute("orderId", razorpayOrderId);
            model.addAttribute("fee", fee);
            model.addAttribute("studentName", fee.getStudent().getName());
            model.addAttribute("studentContact", fee.getStudent().getContact());

            return "student/payment";

        } catch (Exception e) {
            e.printStackTrace();
            return "redirect:/student/dashboard?error=order_creation_failed";
        }
    }

    @RequestMapping(value = "/verify", method = RequestMethod.POST)
    public String verifyPayment(@RequestParam("razorpay_payment_id") String paymentId,
                                @RequestParam("razorpay_order_id") String orderId,
                                @RequestParam("razorpay_signature") String signature,
                                @RequestParam("feeId") int feeId,
                                HttpSession session) {
        
        String role = (String) session.getAttribute("role");
        if (!"student".equalsIgnoreCase(role)) {
            return "redirect:/login";
        }

        try {
            // Verify payment signature
            JSONObject attributes = new JSONObject();
            attributes.put("razorpay_order_id", orderId);
            attributes.put("razorpay_payment_id", paymentId);
            attributes.put("razorpay_signature", signature);

            boolean isValid = Utils.verifyPaymentSignature(attributes, RAZORPAY_SECRET);

            if (isValid) {
                Session dbSession = HibernateUtil.getSessionFactory().openSession();
                Transaction tx = dbSession.beginTransaction();

                FeeRecord fee = (FeeRecord) dbSession.get(FeeRecord.class, feeId);
                if (fee != null) {
                    fee.setStatus("paid");
                    fee.setReceiptNo(paymentId);
                    dbSession.update(fee);
                    tx.commit();

                    // Send Confirmation Email
                    String emailBody = "Dear " + fee.getStudent().getName() + ",\n\n"
                                     + "We have successfully received your payment of ₹" + fee.getAmount() + ".\n"
                                     + "Transaction Reference: " + paymentId + "\n\n"
                                     + "Thank you,\nSmartFee Administration";
                    EmailUtil.sendEmail("rajjrana81@gmail.com", "Payment Success Invoice Reference: " + paymentId, emailBody);
                }
                dbSession.close();
                return "redirect:/student/dashboard?success=payment_completed";
            } else {
                return "redirect:/student/dashboard?error=signature_invalid";
            }

        } catch (Exception e) {
            e.printStackTrace();
            return "redirect:/student/dashboard?error=verification_exception";
        }
    }

    @RequestMapping("/viewReceipt")
    public void downloadReceipt(@RequestParam("feeId") int feeId, HttpServletResponse response, HttpSession session) {
        try {
            Session dbSession = HibernateUtil.getSessionFactory().openSession();
            FeeRecord fee = (FeeRecord) dbSession.get(FeeRecord.class, feeId);
            dbSession.close();

            if (fee == null) return;

            response.setContentType("application/pdf");
            response.setHeader("Content-Disposition", "attachment; filename=receipt_" + feeId + ".pdf");

            Document document = new Document();
            PdfWriter.getInstance(document, response.getOutputStream());

            document.open();
            Paragraph title = new Paragraph("SmartFee - Fee Receipt",
                    FontFactory.getFont(FontFactory.HELVETICA_BOLD, 20, BaseColor.DARK_GRAY));
            title.setAlignment(Element.ALIGN_CENTER);
            document.add(title);
            document.add(new Paragraph(" "));
            
            PdfPTable table = new PdfPTable(2);
            table.setWidthPercentage(100);
            
            table.addCell("Receipt Number");
            table.addCell(fee.getReceiptNo() != null ? fee.getReceiptNo() : "N/A");

            table.addCell("Enrollment No");
            table.addCell(fee.getStudent().getEnrollmentNo());

            table.addCell("Student Name");
            table.addCell(fee.getStudent().getName());

            table.addCell("Amount Paid");
            table.addCell("₹ " + fee.getAmount());

            table.addCell("Status");
            table.addCell(fee.getStatus().toUpperCase());

            table.addCell("Date of Generation");
            table.addCell(new Date().toString());

            document.add(table);
            document.close();
            response.getOutputStream().flush();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
