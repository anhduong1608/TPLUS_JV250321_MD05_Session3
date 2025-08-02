package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Student;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

@WebServlet(name = "StudentController", value = "/StudentController")
public class StudentController extends HttpServlet {
    private final List<Student> students = new ArrayList<>();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action.equals("updateintity")) {
            int id = Integer.parseInt(request.getParameter("studentId"));
            Optional<Student> student = students.stream().filter(s -> s.getId() == id).findFirst();
            if (student.isPresent()) {
                request.setAttribute("id", student.get().getId());
                request.setAttribute("name", student.get().getName());
                request.setAttribute("age", student.get().getAge());
                request.setAttribute("address", student.get().getAddress());
                request.getRequestDispatcher("/view/update_student.jsp").forward(request, response);
            } else {
                System.err.println("Student not found");
            }
        } else if (action.equals("delete")) {
            int id = Integer.parseInt(request.getParameter("studentId"));
            Optional<Student> student = students.stream().filter(s -> s.getId() == id).findFirst();
            students.removeIf(s -> s.getId() == id);
            findAllStudents(request, response);
        }
    }

    public void findAllStudents(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("students", students);
        request.getRequestDispatcher("/view/student_list.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        if (action.equals("add")) {
            Student student = new Student();
            student.setName(request.getParameter("student_name"));
            student.setAge(Integer.parseInt(request.getParameter("student_age")));
            student.setAddress(request.getParameter("student_address"));
            students.add(student);
            findAllStudents(request, response);
        } else if (action.equals("update")) {
            Student student = new Student();
//            student.setAge(Integer.parseInt(request.getParameter("student_age")));
//            student.setAddress(request.getParameter("student_address"));
            for (Student s : students) {
                if (s.getId() == Integer.parseInt(request.getParameter("ID"))) {
                    s.setName(request.getParameter("student_name"));
                    s.setAge(Integer.parseInt(request.getParameter("student_age")));
                    s.setAddress(request.getParameter("student_address"));
                }

            }
            findAllStudents(request, response);
        } else if (action.equals("login")) {
            String username = request.getParameter("username");
            String password = request.getParameter("password");

            if (username.equals("admin") && password.equals("123456789")) {
                request.getRequestDispatcher("/view/student_list.jsp").forward(request, response);
            } else {
                request.setAttribute("msg", "user name or password is incorrect!");
                request.getRequestDispatcher("/view/login.jsp").forward(request, response);
            }

        }
    }
}