package com.smartfee.model;

import javax.persistence.Column;

import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.Table;

import javax.persistence.CascadeType;

import java.util.List;
import javax.persistence.OneToMany;

@Entity
@Table(name = "student")
public class Student {

    @Id
    @Column(name = "enrollment_no")   // ✅ ADD THIS
    private String enrollmentNo;

    private String name;
    private String division;
    private int sem;
    private String contact;

    @Column(name = "photo_url")
    private String photoUrl;
    
    @OneToMany(mappedBy = "student", cascade = CascadeType.ALL)
    private List<FeeRecord> feeRecords;

    // Getters and Setters

    public String getEnrollmentNo() {
        return enrollmentNo;
    }

    public void setEnrollmentNo(String enrollmentNo) {
        this.enrollmentNo = enrollmentNo;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getDivision() {
        return division;
    }

    public void setDivision(String division) {
        this.division = division;
    }

    public int getSem() {
        return sem;
    }

    public void setSem(int sem) {
        this.sem = sem;
    }

    public String getContact() {
        return contact;
    }

    public void setContact(String contact) {
        this.contact = contact;
    }

    public String getPhotoUrl() {
        return photoUrl;
    }

    public void setPhotoUrl(String photoUrl) {
        this.photoUrl = photoUrl;
    }
}