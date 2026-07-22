package com.smartfee.util;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.smartfee.model.Student;   // ✅ ADD THIS

public class TestHibernate {

    public static void main(String[] args) {

        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();

        Student s = new Student();
        s.setEnrollmentNo("102");
        s.setName("Rahul");
        s.setDivision("B");
        s.setSem(6);
        s.setContact("8888888888");

        session.save(s);

        tx.commit();
        session.close();

        System.out.println("Data Inserted Successfully ✅");
    }
}