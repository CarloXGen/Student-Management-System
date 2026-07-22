package com.smartfee.model;

import javax.persistence.*;
import java.util.Date;

@Entity
@Table(name = "fee_record")
@Access(AccessType.FIELD)   // ✅ VERY IMPORTANT
public class FeeRecord {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	@Column(name = "fee_id")   // ✅ ADD THIS LINE
	private int feeId;

    @ManyToOne
    @JoinColumn(name = "enrollment_no")
    private Student student;

    private double amount;

    @Temporal(TemporalType.DATE)
    @Column(name = "due_date")   // ✅ ADD HERE
    private Date dueDate;

    private String status;
    
    private String receiptNo;
    
    public String getReceiptNo() {
        return receiptNo;
    }

    public void setReceiptNo(String receiptNo) {
        this.receiptNo = receiptNo;
    }

    public int getFeeId() {
        return feeId;
    }

    public void setFeeId(int feeId) {
        this.feeId = feeId;
    }

    public Student getStudent() {
        return student;
    }

    public void setStudent(Student student) {
        this.student = student;
    }

    public double getAmount() {
        return amount;
    }

    public void setAmount(double amount) {
        this.amount = amount;
    }

    public Date getDueDate() {
        return dueDate;
    }

    public void setDueDate(Date dueDate) {
        this.dueDate = dueDate;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}	