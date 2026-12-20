package com.example.studentcourseapp.controller;

import com.example.studentcourseapp.model.Course;
import com.example.studentcourseapp.model.Student;
import com.example.studentcourseapp.service.CourseService;
import com.example.studentcourseapp.service.StudentService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

@Controller
@RequestMapping("/students")
public class StudentController {
    private final StudentService studentService;
    private final CourseService courseService;

    public StudentController(StudentService studentService, CourseService courseService) {
        this.studentService = studentService;
        this.courseService = courseService;
    }

    @GetMapping("/new")
    public String showStudentForm(Model model) {
        model.addAttribute("student", new Student());
        model.addAttribute("courses", courseService.getAllCourses());
        return "student-form";
    }

    @PostMapping("/save")
    public String saveStudent(@ModelAttribute("student") Student submitted,
                              @RequestParam(required = false) List<Long> courseIds, Model model) {
        try {
            Student student = submitted.getId() == null ? submitted :
                studentService.getStudentById(submitted.getId()).orElseThrow(() -> new IllegalArgumentException("Student not found"));
            student.setName(submitted.getName());
            Set<Course> courses = new HashSet<>();
            if (courseIds != null) {
                for (Long id : courseIds) {
                    courses.add(courseService.getCourseById(id).orElseThrow(() -> new IllegalArgumentException("Course not found")));
                }
            }
            student.setCourses(courses);
            studentService.saveStudent(student);
            return "redirect:/students/list";
        } catch (IllegalArgumentException e) {
            model.addAttribute("error", e.getMessage());
            model.addAttribute("courses", courseService.getAllCourses());
            return "student-form";
        }
    }

    @GetMapping("/list")
    public String listStudents(Model model) {
        model.addAttribute("students", studentService.getAllStudents());
        return "student-list";
    }

    @GetMapping("/edit/{id}")
    public String editStudent(@PathVariable Long id, Model model) {
        model.addAttribute("student", studentService.getStudentById(id).orElseThrow(() -> new IllegalArgumentException("Student not found")));
        model.addAttribute("courses", courseService.getAllCourses());
        return "student-form";
    }

    @GetMapping("/joined")
    public String showStudentCourseJoin(Model model) {
        model.addAttribute("joinedData", studentService.getStudentCourseData());
        return "student-course-join";
    }
}