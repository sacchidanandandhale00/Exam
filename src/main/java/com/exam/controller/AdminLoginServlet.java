package com.exam.controller;

import com.exam.dao.AdminDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/admin-login")
public class AdminLoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private final AdminDAO adminDAO = new AdminDAO();

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String action = request.getParameter("action");
		HttpSession session = request.getSession(false);

		if ("logout".equalsIgnoreCase(action)) {
			if (session != null) {
				session.removeAttribute("adminUser");
				if (session.getAttribute("student") == null) {
					session.invalidate();
				}
			}
			response.sendRedirect("admin-login.jsp?msg=logged_out");
			return;
		}

		if (session != null && session.getAttribute("adminUser") != null) {
			response.sendRedirect("admin-dashboard.jsp");
			return;
		}

		request.getRequestDispatcher("admin-login.jsp").forward(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String username = trimOrNull(request.getParameter("username"));
		String password = trimOrNull(request.getParameter("password"));

		if (username == null || password == null) {
			request.setAttribute("error", "Please enter both username and password.");
			request.getRequestDispatcher("admin-login.jsp").forward(request, response);
			return;
		}

		if (adminDAO.validateAdmin(username, password)) {
			HttpSession session = request.getSession(true);
			session.setAttribute("adminUser", username);
			response.sendRedirect("admin-dashboard.jsp");
		} else {
			request.setAttribute("error", "Invalid admin username or password.");
			request.getRequestDispatcher("admin-login.jsp").forward(request, response);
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
