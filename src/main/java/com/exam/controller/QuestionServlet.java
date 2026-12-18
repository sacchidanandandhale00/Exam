package com.exam.controller;

import com.exam.dao.QuestionDAO;
import com.exam.model.Question;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.Set;

@WebServlet("/question")
public class QuestionServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static final Set<String> VALID_OPTIONS = Set.of("A", "B", "C", "D");
	private final QuestionDAO questionDAO = new QuestionDAO();

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		if (!isAdminLoggedIn(request)) {
			response.sendRedirect("admin-login.jsp?error=auth_required");
			return;
		}
		String editId = request.getParameter("editId");
		if (editId != null && !editId.trim().isEmpty()) {
			response.sendRedirect("admin-dashboard.jsp?editId=" + editId.trim());
			return;
		}
		response.sendRedirect("admin-dashboard.jsp");
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		if (!isAdminLoggedIn(request)) {
			response.sendRedirect("admin-login.jsp?error=auth_required");
			return;
		}

		request.setCharacterEncoding("UTF-8");
		String action = request.getParameter("action");

		if ("add".equalsIgnoreCase(action)) {
			handleAdd(request, response);
		} else if ("update".equalsIgnoreCase(action)) {
			handleUpdate(request, response);
		} else if ("delete".equalsIgnoreCase(action)) {
			handleDelete(request, response);
		} else {
			response.sendRedirect("admin-dashboard.jsp?error=invalid_action");
		}
	}

	private void handleAdd(HttpServletRequest request, HttpServletResponse response) throws IOException {
		Question q = extractQuestion(request);
		if (q == null) {
			response.sendRedirect("admin-dashboard.jsp?error=invalid_fields");
			return;
		}
		boolean ok = questionDAO.addQuestion(q);
		response.sendRedirect(ok ? "admin-dashboard.jsp?msg=added" : "admin-dashboard.jsp?error=db_error");
	}

	private void handleUpdate(HttpServletRequest request, HttpServletResponse response) throws IOException {
		int id = parseId(request.getParameter("id"));
		Question q = extractQuestion(request);
		if (id <= 0 || q == null) {
			response.sendRedirect("admin-dashboard.jsp?error=invalid_fields");
			return;
		}
		q.setId(id);
		boolean ok = questionDAO.updateQuestion(q);
		response.sendRedirect(ok ? "admin-dashboard.jsp?msg=updated" : "admin-dashboard.jsp?error=db_error");
	}

	private void handleDelete(HttpServletRequest request, HttpServletResponse response) throws IOException {
		int id = parseId(request.getParameter("id"));
		if (id <= 0) {
			response.sendRedirect("admin-dashboard.jsp?error=invalid_id");
			return;
		}
		boolean ok = questionDAO.deleteQuestion(id);
		response.sendRedirect(ok ? "admin-dashboard.jsp?msg=deleted" : "admin-dashboard.jsp?error=db_error");
	}

	private Question extractQuestion(HttpServletRequest request) {
		String que = trimOrNull(request.getParameter("que"));
		String opA = trimOrNull(request.getParameter("op_a"));
		String opB = trimOrNull(request.getParameter("op_b"));
		String opC = trimOrNull(request.getParameter("op_c"));
		String opD = trimOrNull(request.getParameter("op_d"));
		String corrA = trimOrNull(request.getParameter("corr_a"));

		if (que == null || opA == null || opB == null || opC == null || opD == null || corrA == null) {
			return null;
		}
		String normalizedCorr = corrA.toUpperCase();
		if (!VALID_OPTIONS.contains(normalizedCorr)) {
			return null;
		}

		Question q = new Question();
		q.setQue(que);
		q.setOp_a(opA);
		q.setOp_b(opB);
		q.setOp_c(opC);
		q.setOp_d(opD);
		q.setCorr_a(normalizedCorr);
		return q;
	}

	private boolean isAdminLoggedIn(HttpServletRequest request) {
		HttpSession session = request.getSession(false);
		return session != null && session.getAttribute("adminUser") != null;
	}

	private int parseId(String raw) {
		if (raw == null) {
			return -1;
		}
		try {
			return Integer.parseInt(raw.trim());
		} catch (NumberFormatException e) {
			return -1;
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
