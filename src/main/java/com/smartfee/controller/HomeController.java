package com.smartfee.controller;

import javax.servlet.http.HttpSession;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.mindrot.jbcrypt.BCrypt;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import com.smartfee.model.Student;
import com.smartfee.model.Faculty;
import com.smartfee.model.User;
import com.smartfee.util.EmailUtil;
import com.smartfee.util.HibernateUtil;

@Controller
public class HomeController {

    @RequestMapping("/")
    public String home(HttpSession session) {
        String role = (String) session.getAttribute("role");
        if (role == null) {
            return "redirect:/login";
        }
        
        switch (role.toLowerCase()) {
            case "admin":
                return "redirect:/admin/dashboard";
            case "faculty":
                return "redirect:/faculty/dashboard";
            case "student":
                return "redirect:/student/dashboard";
            default:
                return "redirect:/login";
        }
    }

    @RequestMapping("/login")
    public String loginPage() {
        return "login";
    }

    @RequestMapping(value = "/doLogin", method = RequestMethod.POST)
    public String doLogin(@RequestParam("username") String username,
                          @RequestParam("password") String password,
                          HttpSession session) {

        Session dbSession = HibernateUtil.getSessionFactory().openSession();
        User user = null;
        try {
            user = (User) dbSession
                .createQuery("from User where username = :u")
                .setParameter("u", username)
                .uniqueResult();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            dbSession.close();
        }

        if (user != null && BCrypt.checkpw(password, user.getPassword())) {
            session.setAttribute("username", user.getUsername());
            session.setAttribute("role", user.getRole());

            if ("student".equalsIgnoreCase(user.getRole())) {
                session.setAttribute("enrollmentNo", user.getEnrollmentNo());
                // Fetch student name to store in session
                Session sSession = HibernateUtil.getSessionFactory().openSession();
                Student student = (Student) sSession.get(Student.class, user.getEnrollmentNo());
                if (student != null) {
                    session.setAttribute("displayName", student.getName());
                } else {
                    session.setAttribute("displayName", user.getUsername());
                }
                sSession.close();

            } else if ("faculty".equalsIgnoreCase(user.getRole())) {
                session.setAttribute("facultyId", user.getFacultyId());
                // Fetch faculty name to store in session
                Session fSession = HibernateUtil.getSessionFactory().openSession();
                Faculty faculty = (Faculty) fSession.get(Faculty.class, user.getFacultyId());
                if (faculty != null) {
                    session.setAttribute("displayName", faculty.getName());
                } else {
                    session.setAttribute("displayName", user.getUsername());
                }
                fSession.close();
            } else {
                session.setAttribute("displayName", "Admin");
            }

            return "redirect:/";
        }

        return "redirect:/login?error=true";
    }

    @RequestMapping("/signup")
    public String signupPage() {
        return "signup";
    }

    @RequestMapping(value = "/doSignup", method = RequestMethod.POST)
    public String doSignup(@RequestParam("username") String username,
                          @RequestParam("password") String password,
                          @RequestParam("role") String role,
                          @RequestParam(value = "enrollmentNo", required = false) String enrollmentNo,
                          @RequestParam(value = "facultyId", required = false) String facultyId,
                          Model model) {

        Session session = HibernateUtil.getSessionFactory().openSession();
        User existingUser = null;
        try {
            existingUser = (User) session
                .createQuery("from User where username = :u")
                .setParameter("u", username)
                .uniqueResult();
        } catch (Exception e) {
            e.printStackTrace();
        }

        if (existingUser != null) {
            session.close();
            model.addAttribute("error", "Username already exists ❌");
            return "signup";
        }

        Transaction tx = session.beginTransaction();
        try {
            String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());
            User user = new User();
            user.setUsername(username);
            user.setPassword(hashedPassword);
            user.setRole(role);

            if ("student".equalsIgnoreCase(role)) {
                user.setEnrollmentNo(enrollmentNo);
                // Ensure a Student record exists in the DB
                Student student = (Student) session.get(Student.class, enrollmentNo);
                if (student == null) {
                    student = new Student();
                    student.setEnrollmentNo(enrollmentNo);
                    student.setName(username);
                    student.setSem(1); // default sem
                    student.setDivision("A"); // default division
                    session.save(student);
                }
            } else if ("faculty".equalsIgnoreCase(role)) {
                user.setFacultyId(facultyId);
                // Ensure a Faculty record exists in the DB
                Faculty faculty = (Faculty) session.get(Faculty.class, facultyId);
                if (faculty == null) {
                    faculty = new Faculty();
                    faculty.setFacultyId(facultyId);
                    faculty.setName(username);
                    faculty.setDepartment("Computer Science"); // default department
                    session.save(faculty);
                }
            }

            session.save(user);
            tx.commit();

            // Send notification email asynchronously / non-blocking
            String emailText = "Welcome " + username + " to SmartFee! You have registered as a " + role + ".";
            EmailUtil.sendEmail("rajjrana81@gmail.com", "Signup Success Confirmation", emailText);

        } catch (Exception e) {
            tx.rollback();
            e.printStackTrace();
            model.addAttribute("error", "Signup failed: " + e.getMessage());
            return "signup";
        } finally {
            session.close();
        }

        return "redirect:/login?signup=success";
    }

    @RequestMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}
