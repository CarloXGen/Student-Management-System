package com.smartfee.model;

import javax.persistence.*;

@Entity
@Table(name = "users")
public class User {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    private String username;
    private String password;
    private String role; // admin or student
    private String enrollmentNo;
    private String facultyId;

	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getUsername() {
		return username;
	}
	public void setUsername(String username) {
		this.username = username;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	public String getRole() {
		return role;
	}
	public void setRole(String role) {
		this.role = role;
	}
	public String getEnrollmentNo() {
	    return enrollmentNo;
	}

	public void setEnrollmentNo(String enrollmentNo) {
	    this.enrollmentNo = enrollmentNo;
	}

	public String getFacultyId() {
	    return facultyId;
	}

	public void setFacultyId(String facultyId) {
	    this.facultyId = facultyId;
	}
}