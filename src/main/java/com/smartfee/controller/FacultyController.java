package com.smartfee.controller;

import java.util.Date;
import java.util.List;
import javax.servlet.http.HttpSession;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import com.smartfee.model.Student;
import com.smartfee.model.Faculty;
import com.smartfee.model.Course;
import com.smartfee.model.Attendance;
import com.smartfee.model.Marks;
import com.smartfee.util.HibernateUtil;

@Controller
@RequestMapping("/faculty")
public class FacultyController {

    private boolean checkFaculty(HttpSession session) {
        String role = (String) session.getAttribute("role");
        return "faculty".equalsIgnoreCase(role);
    }

    @RequestMapping("/dashboard")
    public String dashboard(Model model, HttpSession session) {
        if (!checkFaculty(session)) return "redirect:/login";

        String facultyId = (String) session.getAttribute("facultyId");
        Session dbSession = HibernateUtil.getSessionFactory().openSession();
        
        Faculty faculty = (Faculty) dbSession.get(Faculty.class, facultyId);
        List<Course> courses = dbSession.createQuery("from Course").list();
        List<Student> students = dbSession.createQuery("from Student").list();
        dbSession.close();

        model.addAttribute("faculty", faculty);
        model.addAttribute("coursesCount", courses.size());
        model.addAttribute("studentsCount", students.size());
        return "faculty/dashboard";
    }

    @RequestMapping("/attendance")
    public String attendanceView(Model model, HttpSession session,
                                 @RequestParam(value = "courseId", required = false) Integer courseId,
                                 @RequestParam(value = "sem", required = false) Integer sem) {
        if (!checkFaculty(session)) return "redirect:/login";

        Session dbSession = HibernateUtil.getSessionFactory().openSession();
        List<Course> courses = dbSession.createQuery("from Course").list();
        
        List<Student> students = null;
        if (sem != null) {
            students = dbSession.createQuery("from Student where sem = :sem")
                    .setParameter("sem", sem)
                    .list();
        }
        dbSession.close();

        model.addAttribute("courses", courses);
        model.addAttribute("students", students);
        model.addAttribute("selectedCourseId", courseId);
        model.addAttribute("selectedSem", sem);
        return "faculty/attendance";
    }

    @RequestMapping(value = "/saveAttendance", method = RequestMethod.POST)
    public String saveAttendance(@RequestParam("courseId") int courseId,
                                 @RequestParam("attendanceDate") String dateStr,
                                 @RequestParam("enrollmentNos") List<String> enrollmentNos,
                                 @RequestParam("statuses") List<String> statuses,
                                 HttpSession session) {
        if (!checkFaculty(session)) return "redirect:/login";

        Session dbSession = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = dbSession.beginTransaction();

        try {
            Course course = (Course) dbSession.get(Course.class, courseId);
            Date date = new java.text.SimpleDateFormat("yyyy-MM-dd").parse(dateStr);

            for (int i = 0; i < enrollmentNos.size(); i++) {
                String eno = enrollmentNos.get(i);
                String status = statuses.get(i);

                Student student = (Student) dbSession.get(Student.class, eno);
                if (student != null) {
                    Attendance att = new Attendance();
                    att.setStudent(student);
                    att.setCourse(course);
                    att.setDate(date);
                    att.setStatus(status);
                    dbSession.save(att);
                }
            }
            tx.commit();
        } catch (Exception e) {
            tx.rollback();
            e.printStackTrace();
            return "redirect:/faculty/attendance?error=save_failed";
        } finally {
            dbSession.close();
        }

        return "redirect:/faculty/attendance?success=marked";
    }

    @RequestMapping("/marks")
    public String marksView(Model model, HttpSession session,
                            @RequestParam(value = "courseId", required = false) Integer courseId,
                            @RequestParam(value = "sem", required = false) Integer sem) {
        if (!checkFaculty(session)) return "redirect:/login";

        Session dbSession = HibernateUtil.getSessionFactory().openSession();
        List<Course> courses = dbSession.createQuery("from Course").list();
        List<Student> students = null;

        if (sem != null) {
            students = dbSession.createQuery("from Student where sem = :sem")
                    .setParameter("sem", sem)
                    .list();
        }
        dbSession.close();

        model.addAttribute("courses", courses);
        model.addAttribute("students", students);
        model.addAttribute("selectedCourseId", courseId);
        model.addAttribute("selectedSem", sem);
        return "faculty/marks";
    }

    @RequestMapping(value = "/saveMarks", method = RequestMethod.POST)
    public String saveMarks(@RequestParam("courseId") int courseId,
                            @RequestParam("examName") String examName,
                            @RequestParam("enrollmentNos") List<String> enrollmentNos,
                            @RequestParam("marksObtained") List<Double> marksObtained,
                            @RequestParam("maxMarks") List<Double> maxMarks,
                            HttpSession session) {
        if (!checkFaculty(session)) return "redirect:/login";

        Session dbSession = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = dbSession.beginTransaction();

        try {
            Course course = (Course) dbSession.get(Course.class, courseId);

            for (int i = 0; i < enrollmentNos.size(); i++) {
                String eno = enrollmentNos.get(i);
                Double marks = marksObtained.get(i);
                Double max = maxMarks.get(i);

                Student student = (Student) dbSession.get(Student.class, eno);
                if (student != null) {
                    Marks mark = new Marks();
                    mark.setStudent(student);
                    mark.setCourse(course);
                    mark.setExamName(examName);
                    mark.setMarksObtained(marks != null ? marks : 0.0);
                    mark.setMaxMarks(max != null ? max : 100.0);
                    dbSession.save(mark);
                }
            }
            tx.commit();
        } catch (Exception e) {
            tx.rollback();
            e.printStackTrace();
            return "redirect:/faculty/marks?error=save_failed";
        } finally {
            dbSession.close();
        }

        return "redirect:/faculty/marks?success=saved";
    }
}
