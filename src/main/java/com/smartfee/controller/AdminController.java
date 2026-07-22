package com.smartfee.controller;

import java.util.ArrayList;
import java.util.List;
import javax.servlet.http.HttpServletResponse;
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
import com.smartfee.model.Faculty;
import com.smartfee.model.Course;
import com.smartfee.model.FeeRecord;
import com.smartfee.util.EmailUtil;
import com.smartfee.util.CloudinaryUtil;
import com.smartfee.util.HibernateUtil;

import com.itextpdf.text.*;
import com.itextpdf.text.pdf.*;
import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

@Controller
@RequestMapping("/admin")
public class AdminController {

    private boolean checkAdmin(HttpSession session) {
        String role = (String) session.getAttribute("role");
        return "admin".equalsIgnoreCase(role);
    }

    @RequestMapping("/dashboard")
    public String dashboard(Model model, HttpSession session) {
        if (!checkAdmin(session)) return "redirect:/login";

        Session dbSession = HibernateUtil.getSessionFactory().openSession();
        List<Student> students = dbSession.createQuery("from Student").list();
        List<Faculty> faculty = dbSession.createQuery("from Faculty").list();
        List<FeeRecord> feeList = dbSession.createQuery("from FeeRecord").list();
        List<Course> courses = dbSession.createQuery("from Course").list();
        dbSession.close();

        double paidAmount = feeList.stream()
                .filter(f -> "paid".equalsIgnoreCase(f.getStatus()))
                .mapToDouble(FeeRecord::getAmount)
                .sum();

        double pendingAmount = feeList.stream()
                .filter(f -> "pending".equalsIgnoreCase(f.getStatus()))
                .mapToDouble(FeeRecord::getAmount)
                .sum();

        long paidCount = feeList.stream().filter(f -> "paid".equalsIgnoreCase(f.getStatus())).count();
        long pendingCount = feeList.stream().filter(f -> "pending".equalsIgnoreCase(f.getStatus())).count();

        model.addAttribute("totalStudents", students.size());
        model.addAttribute("totalFaculty", faculty.size());
        model.addAttribute("totalCourses", courses.size());
        model.addAttribute("totalFeesCount", feeList.size());
        model.addAttribute("paidAmount", paidAmount);
        model.addAttribute("pendingAmount", pendingAmount);
        model.addAttribute("paidFeesCount", paidCount);
        model.addAttribute("pendingFeesCount", pendingCount);

        return "admin/dashboard";
    }

    @RequestMapping("/students")
    public String manageStudents(Model model, HttpSession session, 
                                 @RequestParam(value = "search", required = false) String search) {
        if (!checkAdmin(session)) return "redirect:/login";

        Session dbSession = HibernateUtil.getSessionFactory().openSession();
        List<Student> list;
        if (search != null && !search.trim().isEmpty()) {
            list = dbSession.createQuery("from Student where enrollmentNo like :search or name like :search")
                    .setParameter("search", "%" + search + "%")
                    .list();
        } else {
            list = dbSession.createQuery("from Student").list();
        }
        dbSession.close();

        model.addAttribute("students", list);
        model.addAttribute("searchQuery", search);
        return "admin/students";
    }

    @RequestMapping(value = "/addStudent", method = RequestMethod.POST)
    public String addStudent(@RequestParam("enrollmentNo") String enrollmentNo,
                             @RequestParam("name") String name,
                             @RequestParam("division") String division,
                             @RequestParam("sem") int sem,
                             @RequestParam("contact") String contact,
                             @RequestParam(value = "photo", required = false) MultipartFile photo,
                             HttpSession session) {
        if (!checkAdmin(session)) return "redirect:/login";

        String photoUrl = null;
        if (photo != null && !photo.isEmpty()) {
            photoUrl = CloudinaryUtil.uploadFile(photo);
        }

        Session dbSession = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = dbSession.beginTransaction();

        try {
            Student student = new Student();
            student.setEnrollmentNo(enrollmentNo);
            student.setName(name);
            student.setDivision(division);
            student.setSem(sem);
            student.setContact(contact);
            student.setPhotoUrl(photoUrl);

            dbSession.save(student);
            tx.commit();
        } catch (Exception e) {
            tx.rollback();
            e.printStackTrace();
        } finally {
            dbSession.close();
        }

        return "redirect:/admin/students?success=add";
    }

    @RequestMapping("/editStudent")
    public String editStudent(@RequestParam("enrollmentNo") String enrollmentNo, Model model, HttpSession session) {
        if (!checkAdmin(session)) return "redirect:/login";

        Session dbSession = HibernateUtil.getSessionFactory().openSession();
        Student student = (Student) dbSession.get(Student.class, enrollmentNo);
        dbSession.close();

        model.addAttribute("student", student);
        return "admin/editStudent";
    }

    @RequestMapping(value = "/updateStudent", method = RequestMethod.POST)
    public String updateStudent(@RequestParam("enrollmentNo") String enrollmentNo,
                                @RequestParam("name") String name,
                                @RequestParam("division") String division,
                                @RequestParam("sem") int sem,
                                @RequestParam("contact") String contact,
                                @RequestParam(value = "photo", required = false) MultipartFile photo,
                                HttpSession session) {
        if (!checkAdmin(session)) return "redirect:/login";

        Session dbSession = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = dbSession.beginTransaction();

        try {
            Student student = (Student) dbSession.get(Student.class, enrollmentNo);
            if (student != null) {
                student.setName(name);
                student.setDivision(division);
                student.setSem(sem);
                student.setContact(contact);
                
                if (photo != null && !photo.isEmpty()) {
                    String photoUrl = CloudinaryUtil.uploadFile(photo);
                    if (photoUrl != null) {
                        student.setPhotoUrl(photoUrl);
                    }
                }
                dbSession.update(student);
            }
            tx.commit();
        } catch (Exception e) {
            tx.rollback();
            e.printStackTrace();
        } finally {
            dbSession.close();
        }

        return "redirect:/admin/students?success=update";
    }

    @RequestMapping("/deleteStudent")
    public String deleteStudent(@RequestParam("enrollmentNo") String enrollmentNo, HttpSession session) {
        if (!checkAdmin(session)) return "redirect:/login";

        Session dbSession = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = dbSession.beginTransaction();
        try {
            Student student = (Student) dbSession.get(Student.class, enrollmentNo);
            if (student != null) {
                dbSession.delete(student);
            }
            tx.commit();
        } catch (Exception e) {
            tx.rollback();
            e.printStackTrace();
        } finally {
            dbSession.close();
        }

        return "redirect:/admin/students?success=delete";
    }

    @RequestMapping("/faculty")
    public String manageFaculty(Model model, HttpSession session) {
        if (!checkAdmin(session)) return "redirect:/login";

        Session dbSession = HibernateUtil.getSessionFactory().openSession();
        List<Faculty> list = dbSession.createQuery("from Faculty").list();
        dbSession.close();

        model.addAttribute("facultyList", list);
        return "admin/faculty";
    }

    @RequestMapping(value = "/addFaculty", method = RequestMethod.POST)
    public String addFaculty(@RequestParam("facultyId") String facultyId,
                             @RequestParam("name") String name,
                             @RequestParam("email") String email,
                             @RequestParam("department") String department,
                             @RequestParam("contact") String contact,
                             @RequestParam(value = "photo", required = false) MultipartFile photo,
                             HttpSession session) {
        if (!checkAdmin(session)) return "redirect:/login";

        String photoUrl = null;
        if (photo != null && !photo.isEmpty()) {
            photoUrl = CloudinaryUtil.uploadFile(photo);
        }

        Session dbSession = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = dbSession.beginTransaction();

        try {
            Faculty f = new Faculty();
            f.setFacultyId(facultyId);
            f.setName(name);
            f.setEmail(email);
            f.setDepartment(department);
            f.setContact(contact);
            f.setPhotoUrl(photoUrl);

            dbSession.save(f);
            tx.commit();
        } catch (Exception e) {
            tx.rollback();
            e.printStackTrace();
        } finally {
            dbSession.close();
        }

        return "redirect:/admin/faculty?success=add";
    }

    @RequestMapping("/deleteFaculty")
    public String deleteFaculty(@RequestParam("facultyId") String facultyId, HttpSession session) {
        if (!checkAdmin(session)) return "redirect:/login";

        Session dbSession = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = dbSession.beginTransaction();
        try {
            Faculty faculty = (Faculty) dbSession.get(Faculty.class, facultyId);
            if (faculty != null) {
                dbSession.delete(faculty);
            }
            tx.commit();
        } catch (Exception e) {
            tx.rollback();
            e.printStackTrace();
        } finally {
            dbSession.close();
        }

        return "redirect:/admin/faculty?success=delete";
    }

    @RequestMapping("/courses")
    public String manageCourses(Model model, HttpSession session) {
        if (!checkAdmin(session)) return "redirect:/login";

        Session dbSession = HibernateUtil.getSessionFactory().openSession();
        List<Course> list = dbSession.createQuery("from Course").list();
        dbSession.close();

        model.addAttribute("courses", list);
        return "admin/courses";
    }

    @RequestMapping(value = "/addCourse", method = RequestMethod.POST)
    public String addCourse(@RequestParam("courseName") String courseName,
                             @RequestParam("courseCode") String courseCode,
                             @RequestParam("sem") int sem,
                             HttpSession session) {
        if (!checkAdmin(session)) return "redirect:/login";

        Session dbSession = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = dbSession.beginTransaction();
        try {
            Course c = new Course();
            c.setCourseName(courseName);
            c.setCourseCode(courseCode);
            c.setSem(sem);
            dbSession.save(c);
            tx.commit();
        } catch (Exception e) {
            tx.rollback();
            e.printStackTrace();
        } finally {
            dbSession.close();
        }

        return "redirect:/admin/courses?success=add";
    }

    @RequestMapping("/deleteCourse")
    public String deleteCourse(@RequestParam("id") int id, HttpSession session) {
        if (!checkAdmin(session)) return "redirect:/login";

        Session dbSession = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = dbSession.beginTransaction();
        try {
            Course c = (Course) dbSession.get(Course.class, id);
            if (c != null) {
                dbSession.delete(c);
            }
            tx.commit();
        } catch (Exception e) {
            tx.rollback();
            e.printStackTrace();
        } finally {
            dbSession.close();
        }

        return "redirect:/admin/courses?success=delete";
    }

    @RequestMapping("/fees")
    public String manageFees(Model model, HttpSession session,
                             @RequestParam(value = "status", required = false) String status) {
        if (!checkAdmin(session)) return "redirect:/login";

        Session dbSession = HibernateUtil.getSessionFactory().openSession();
        List<FeeRecord> fees;
        if (status != null && !"all".equalsIgnoreCase(status)) {
            fees = dbSession.createQuery("from FeeRecord where status = :status")
                    .setParameter("status", status)
                    .list();
        } else {
            fees = dbSession.createQuery("from FeeRecord").list();
        }
        dbSession.close();

        model.addAttribute("fees", fees);
        model.addAttribute("selectedStatus", status);
        return "admin/fees";
    }

    @RequestMapping(value = "/addFee", method = RequestMethod.POST)
    public String addFee(@RequestParam("enrollmentNo") String enrollmentNo,
                         @RequestParam("amount") double amount,
                         @RequestParam("dueDate") String dueDateStr,
                         @RequestParam("status") String status,
                         HttpSession session) {
        if (!checkAdmin(session)) return "redirect:/login";

        Session dbSession = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = dbSession.beginTransaction();

        try {
            Student student = (Student) dbSession.get(Student.class, enrollmentNo);
            if (student == null) {
                return "redirect:/admin/fees?error=student_not_found";
            }

            FeeRecord f = new FeeRecord();
            f.setStudent(student);
            f.setAmount(amount);
            f.setStatus(status);
            f.setDueDate(new java.text.SimpleDateFormat("yyyy-MM-dd").parse(dueDateStr));
            f.setReceiptNo("RCPT-GEN-" + System.currentTimeMillis());

            dbSession.save(f);
            tx.commit();

            // Send notification
            EmailUtil.sendEmail(student.getContact() != null ? "student@gmail.com" : "student@gmail.com",
                    "New Fee Assigned",
                    "A new fee of ₹" + amount + " has been assigned to you. Due date: " + dueDateStr);

        } catch (Exception e) {
            tx.rollback();
            e.printStackTrace();
        } finally {
            dbSession.close();
        }

        return "redirect:/admin/fees?success=add";
    }

    @RequestMapping("/approvePayment")
    public String approvePayment(@RequestParam("id") int id, HttpSession session) {
        if (!checkAdmin(session)) return "redirect:/login";

        Session dbSession = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = dbSession.beginTransaction();
        try {
            FeeRecord f = (FeeRecord) dbSession.get(FeeRecord.class, id);
            if (f != null) {
                f.setStatus("paid");
                dbSession.update(f);
                tx.commit();

                EmailUtil.sendEmail("student@gmail.com",
                        "Payment Approved",
                        "Your payment of ₹" + f.getAmount() + " (Fee ID: " + f.getFeeId() + ") has been approved.");
            }
        } catch (Exception e) {
            tx.rollback();
            e.printStackTrace();
        } finally {
            dbSession.close();
        }

        return "redirect:/admin/fees?success=approve";
    }

    @RequestMapping("/exportPdf")
    public void exportPdf(HttpServletResponse response, HttpSession session) {
        if (!checkAdmin(session)) return;

        try {
            response.setContentType("application/pdf");
            response.setHeader("Content-Disposition", "attachment; filename=fees_report.pdf");

            Document document = new Document();
            PdfWriter.getInstance(document, response.getOutputStream());

            document.open();
            Paragraph title = new Paragraph("SmartFee - Complete Fee Collections Report",
                    FontFactory.getFont(FontFactory.HELVETICA_BOLD, 18, BaseColor.DARK_GRAY));
            title.setAlignment(Element.ALIGN_CENTER);
            document.add(title);
            document.add(new Paragraph("Generated on: " + new java.util.Date().toString()));
            document.add(Chunk.NEWLINE);

            Session dbSession = HibernateUtil.getSessionFactory().openSession();
            List<FeeRecord> feeList = dbSession.createQuery("from FeeRecord").list();
            dbSession.close();

            PdfPTable table = new PdfPTable(5);
            table.setWidthPercentage(100);
            table.addCell("Fee ID");
            table.addCell("Enrollment No");
            table.addCell("Amount");
            table.addCell("Due Date");
            table.addCell("Status");

            for (FeeRecord f : feeList) {
                table.addCell(String.valueOf(f.getFeeId()));
                table.addCell(f.getStudent() != null ? f.getStudent().getEnrollmentNo() : "N/A");
                table.addCell("INR " + f.getAmount());
                table.addCell(f.getDueDate() != null ? f.getDueDate().toString() : "N/A");
                table.addCell(f.getStatus().toUpperCase());
            }

            document.add(table);
            document.close();
            response.getOutputStream().flush();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @RequestMapping("/exportExcel")
    public void exportExcel(HttpServletResponse response, HttpSession session) {
        if (!checkAdmin(session)) return;

        try {
            response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
            response.setHeader("Content-Disposition", "attachment; filename=fees_report.xlsx");

            Workbook workbook = new XSSFWorkbook();
            Sheet sheet = workbook.createSheet("Fee Records");

            Row header = sheet.createRow(0);
            header.createCell(0).setCellValue("Fee ID");
            header.createCell(1).setCellValue("Enrollment No");
            header.createCell(2).setCellValue("Amount");
            header.createCell(3).setCellValue("Due Date");
            header.createCell(4).setCellValue("Status");

            Session dbSession = HibernateUtil.getSessionFactory().openSession();
            List<FeeRecord> feeList = dbSession.createQuery("from FeeRecord").list();
            dbSession.close();

            int rowNum = 1;
            for (FeeRecord f : feeList) {
                Row row = sheet.createRow(rowNum++);
                row.createCell(0).setCellValue(f.getFeeId());
                row.createCell(1).setCellValue(f.getStudent() != null ? f.getStudent().getEnrollmentNo() : "N/A");
                row.createCell(2).setCellValue(f.getAmount());
                row.createCell(3).setCellValue(f.getDueDate() != null ? f.getDueDate().toString() : "N/A");
                row.createCell(4).setCellValue(f.getStatus());
            }

            for (int i = 0; i < 5; i++) {
                sheet.autoSizeColumn(i);
            }

            workbook.write(response.getOutputStream());
            workbook.close();
            response.getOutputStream().flush();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
