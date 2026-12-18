package com.exam.controller;

import com.exam.dao.StudentDAO;
import com.exam.model.Student;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/student-auth")
public class StudentAuthServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private final StudentDAO studentDAO = new StudentDAO();

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String action = request.getParameter("action");
		HttpSession session = request.getSession(false);

		if ("logout".equalsIgnoreCase(action)) {
			if (session != null) {
				session.removeAttribute("student");
				session.removeAttribute("lastScore");
				session.removeAttribute("lastTotal");
				session.removeAttribute("lastCorrect");
				session.removeAttribute("lastWrong");
				session.removeAttribute("lastUnanswered");
				session.removeAttribute("lastReviewItems");
				if (session.getAttribute("adminUser") == null) {
					session.invalidate();
				}
			}
			response.sendRedirect("student-login.jsp?msg=logged_out");
			return;
		}

		if (session != null && session.getAttribute("student") != null) {
			response.sendRedirect("student-dashboard.jsp");
			return;
		}

		if ("register".equalsIgnoreCase(action)) {
			request.getRequestDispatcher("student-register.jsp").forward(request, response);
			return;
		}
		request.getRequestDispatcher("student-login.jsp").forward(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		String action = request.getParameter("action");

		if ("register".equalsIgnoreCase(action)) {
			handleRegister(request, response);
		} else if ("login".equalsIgnoreCase(action)) {
			handleLogin(request, response);
		} else {
			response.sendRedirect("student-login.jsp");
		}
	}

	private void handleRegister(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String name = trimOrNull(request.getParameter("name"));
		String email = trimOrNull(request.getParameter("email"));
		String password = trimOrNull(request.getParameter("password"));
		String confirmPassword = trimOrNull(request.getParameter("confirmPassword"));

		if (name == null || email == null || password == null || confirmPassword == null) {
			request.setAttribute("error", "All fields are required.");
			request.getRequestDispatcher("student-register.jsp").forward(request, response);
			return;
		}

		if (password.length() < 4) {
			request.setAttribute("error", "Password must be at least 4 characters long.");
			request.getRequestDispatcher("student-register.jsp").forward(request, response);
			return;
		}

		if (!password.equals(confirmPassword)) {
			request.setAttribute("error", "Passwords do not match.");
			request.getRequestDispatcher("student-register.jsp").forward(request, response);
			return;
		}

		String normalizedEmail = email.toLowerCase();
		if (studentDAO.emailExists(normalizedEmail)) {
			request.setAttribute("error", "An account with this email already exists.");
			request.getRequestDispatcher("student-register.jsp").forward(request, response);
			return;
		}

		Student student = new Student(name, normalizedEmail, password);
		if (studentDAO.registerStudent(student)) {
			response.sendRedirect("student-login.jsp?msg=registered");
		} else {
			request.setAttribute("error", "Registration failed. Please check database connection and try again.");
			request.getRequestDispatcher("student-register.jsp").forward(request, response);
		}
	}

	private void handleLogin(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String email = trimOrNull(request.getParameter("email"));
		String password = trimOrNull(request.getParameter("password"));

		if (email == null || password == null) {
			request.setAttribute("error", "Please enter both email and password.");
			request.getRequestDispatcher("student-login.jsp").forward(request, response);
			return;
		}

		Student student = studentDAO.loginStudent(email.toLowerCase(), password);
		if (student != null) {
			HttpSession session = request.getSession(true);
			session.setAttribute("student", student);
			response.sendRedirect("student-dashboard.jsp");
		} else {
			request.setAttribute("error", "Invalid email or password.");
			request.getRequestDispatcher("student-login.jsp").forward(request, response);
		}
	}

	private String trimOrNull(String value) {
		if (value == null) {
			return null;
		}
		String trimmed = value.trim();
		return trimmed.isEmpty() ? null : trimmed;
	}
}
