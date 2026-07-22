package com.smartfee.controller;

import java.util.List;
import javax.servlet.http.HttpSession;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import com.smartfee.model.Student;
import com.smartfee.model.FeeRecord;
import com.smartfee.model.Attendance;
import com.smartfee.model.Marks;
import com.smartfee.util.CloudinaryUtil;
import com.smartfee.util.HibernateUtil;

@Controller
@RequestMapping("/student")
public class StudentController {

    private boolean checkStudent(HttpSession session) {
        String role = (String) session.getAttribute("role");
        return "student".equalsIgnoreCase(role);
    }

    @RequestMapping("/dashboard")
    public String dashboard(Model model, HttpSession session) {
        if (!checkStudent(session)) return "redirect:/login";

        String enrollmentNo = (String) session.getAttribute("enrollmentNo");
        Session dbSession = HibernateUtil.getSessionFactory().openSession();
        
        Student student = (Student) dbSession.get(Student.class, enrollmentNo);
        
        // Fetch fee records
        List<FeeRecord> fees = dbSession.createQuery("from FeeRecord where student.enrollmentNo = :eno")
                .setParameter("eno", enrollmentNo)
                .list();

        // Fetch attendance stats
        List<Attendance> attList = dbSession.createQuery("from Attendance where student.enrollmentNo = :eno")
                .setParameter("eno", enrollmentNo)
                .list();

        double attendancePercentage = 100.0;
        if (!attList.isEmpty()) {
            long presentCount = attList.stream().filter(a -> "Present".equalsIgnoreCase(a.getStatus())).count();
            attendancePercentage = ((double) presentCount / attList.size()) * 100.0;
        } else {
            attendancePercentage = 0.0;
        }

        // Fetch pending fee sum
        double pendingAmount = fees.stream()
                .filter(f -> "pending".equalsIgnoreCase(f.getStatus()))
                .mapToDouble(FeeRecord::getAmount)
                .sum();

        dbSession.close();

        model.addAttribute("student", student);
        model.addAttribute("fees", fees);
        model.addAttribute("attendancePercentage", Math.round(attendancePercentage * 100.0) / 100.0);
        model.addAttribute("pendingAmount", pendingAmount);
        return "student/dashboard";
    }

    @RequestMapping(value = "/uploadPhoto", method = RequestMethod.POST)
    public String uploadPhoto(@RequestParam("photo") MultipartFile photo, HttpSession session) {
        if (!checkStudent(session)) return "redirect:/login";

        String enrollmentNo = (String) session.getAttribute("enrollmentNo");
        if (photo != null && !photo.isEmpty()) {
            String photoUrl = CloudinaryUtil.uploadFile(photo);
            if (photoUrl != null) {
                Session dbSession = HibernateUtil.getSessionFactory().openSession();
                Transaction tx = dbSession.beginTransaction();
                try {
                    Student student = (Student) dbSession.get(Student.class, enrollmentNo);
                    if (student != null) {
                        student.setPhotoUrl(photoUrl);
                        dbSession.update(student);
                    }
                    tx.commit();
                } catch (Exception e) {
                    tx.rollback();
                    e.printStackTrace();
                } finally {
                    dbSession.close();
                }
            }
        }

        return "redirect:/student/dashboard?success=photo";
    }

    @RequestMapping("/academics")
    public String academicsView(Model model, HttpSession session) {
        if (!checkStudent(session)) return "redirect:/login";

        String enrollmentNo = (String) session.getAttribute("enrollmentNo");
        Session dbSession = HibernateUtil.getSessionFactory().openSession();

        List<Attendance> attendance = dbSession.createQuery("from Attendance where student.enrollmentNo = :eno order by date desc")
                .setParameter("eno", enrollmentNo)
                .list();

        List<Marks> marks = dbSession.createQuery("from Marks where student.enrollmentNo = :eno")
                .setParameter("eno", enrollmentNo)
                .list();

        dbSession.close();

        model.addAttribute("attendance", attendance);
        model.addAttribute("marks", marks);
        return "student/academics";
    }
}
