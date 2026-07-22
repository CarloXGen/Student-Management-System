package com.smartfee.bean;

import javax.faces.bean.ManagedBean;

import javax.annotation.PostConstruct;
import javax.servlet.http.HttpSession;

import javax.faces.bean.RequestScoped;
import java.util.Date;
import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.smartfee.model.FeeRecord;
import com.smartfee.model.Student;
import com.smartfee.util.EmailUtil;
import com.smartfee.util.HibernateUtil;

import javax.faces.context.FacesContext;
import javax.servlet.http.HttpServletResponse;

@ManagedBean
@RequestScoped
public class PaymentBean {

    private String enrollmentNo;
    private double amount;
    private String receiptNo;
    private Date paymentDate;

    private String message; // ✅ success message

    @PostConstruct
    public void init() {

        FacesContext fc = FacesContext.getCurrentInstance();
        HttpSession session = (HttpSession) fc.getExternalContext().getSession(false);

        if (session != null) {

            String role = (String) session.getAttribute("role");

            if ("student".equals(role)) {
            	this.enrollmentNo = (String) session.getAttribute("enrollmentNo");
            } else {
                this.enrollmentNo = "";   // admin → no auto-fill
            }
        }
    }
    
    public String submit() {

        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();

        Student student = (Student) session.get(Student.class, enrollmentNo);

        if (student == null) {
            message = "❌ Only students can submit payment!";
            session.close();
            return null;
        }

        FeeRecord existing = (FeeRecord) session.createQuery(
            "from FeeRecord where student.enrollmentNo = :eno and amount = :amt and dueDate = :date"
        )
        .setParameter("eno", enrollmentNo)
        .setParameter("amt", amount)
        .setParameter("date", paymentDate)
        .uniqueResult();

        if (existing != null) {
            message = "❌ Duplicate payment already exists!";
            session.close();
            return null;
        }

        FeeRecord fee = new FeeRecord();
        fee.setStudent(student);
        fee.setAmount(amount);
        fee.setDueDate(paymentDate);
        fee.setStatus("pending");   // ✅ FIXED

        this.receiptNo = "RCPT-" + System.currentTimeMillis();
        fee.setReceiptNo(this.receiptNo);

        session.save(fee);

        tx.commit();
        session.close();

        // ✅ AFTER SAVE
        generateReceipt(fee);

        EmailUtil.sendEmail(
            "student@gmail.com",
            "Payment Submitted",
            "Your payment request is submitted. Awaiting admin approval."
        );

        message = "✅ Payment request submitted!";

        return null;
    }
    
    public void generateReceipt(FeeRecord fee) {
        try {
            com.itextpdf.text.Document document = new com.itextpdf.text.Document();
            com.itextpdf.text.pdf.PdfWriter.getInstance(
                document,
                new java.io.FileOutputStream("receipt_" + fee.getFeeId() + ".pdf")
            );

            document.open();

            document.add(new com.itextpdf.text.Paragraph("Fee Receipt"));
            document.add(new com.itextpdf.text.Paragraph("Enrollment: " 
                    + fee.getStudent().getEnrollmentNo()));
            document.add(new com.itextpdf.text.Paragraph("Amount: ₹" 
                    + fee.getAmount()));
            document.add(new com.itextpdf.text.Paragraph("Status: " 
                    + fee.getStatus()));

            document.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    
    public void downloadReceipt(FeeRecord fee) {
        try {

            FacesContext fc = FacesContext.getCurrentInstance();
            HttpServletResponse response = 
                (HttpServletResponse) fc.getExternalContext().getResponse();

            response.reset();
            response.setContentType("application/pdf");
            response.setHeader("Content-Disposition", 
                "attachment; filename=receipt_" + fee.getFeeId() + ".pdf");

            com.itextpdf.text.Document document = new com.itextpdf.text.Document();
            com.itextpdf.text.pdf.PdfWriter.getInstance(document, response.getOutputStream());

            document.open();

            document.add(new com.itextpdf.text.Paragraph("Fee Receipt"));
            document.add(new com.itextpdf.text.Paragraph("Receipt No: " + fee.getReceiptNo()));
            document.add(new com.itextpdf.text.Paragraph("Enrollment: " 
                    + fee.getStudent().getEnrollmentNo()));
            document.add(new com.itextpdf.text.Paragraph("Amount: ₹" + fee.getAmount()));
            document.add(new com.itextpdf.text.Paragraph("Status: " + fee.getStatus()));

            document.close();

            fc.responseComplete();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    
    private List<FeeRecord> myPayments;

    public List<FeeRecord> getMyPayments() {
        return myPayments;
    }

    public void loadMyPayments() {

        Session session = HibernateUtil.getSessionFactory().openSession();

        myPayments = session.createQuery(
            "from FeeRecord where student.enrollmentNo = :eno"
        )
        .setParameter("eno", enrollmentNo)
        .list();

        session.close();
    }

    // getters & setters

    public String getEnrollmentNo() { return enrollmentNo; }
    public void setMessage(String message) {
		this.message = message;
	}

	public void setEnrollmentNo(String enrollmentNo) { this.enrollmentNo = enrollmentNo; }

    public double getAmount() { return amount; }
    public void setAmount(double amount) { this.amount = amount; }

    public String getReceiptNo() { return receiptNo; }
    public void setReceiptNo(String receiptNo) { this.receiptNo = receiptNo; }

    public Date getPaymentDate() { return paymentDate; }
    public void setPaymentDate(Date paymentDate) { this.paymentDate = paymentDate; }

    public String getMessage() { return message; }
}