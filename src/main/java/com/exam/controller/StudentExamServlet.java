package com.exam.controller;

import com.exam.dao.QuestionDAO;
import com.exam.dao.ResultDAO;
import com.exam.model.ExamReviewItem;
import com.exam.model.Question;
import com.exam.model.Student;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/student-exam")
public class StudentExamServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private final QuestionDAO questionDAO = new QuestionDAO();
	private final ResultDAO resultDAO = new ResultDAO();

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		HttpSession session = request.getSession(false);
		if (session == null || session.getAttribute("student") == null) {
			response.sendRedirect("student-login.jsp?error=auth_required");
			return;
		}

		List<Question> questions = questionDAO.getAllQuestion();
		request.setAttribute("questions", questions);
		request.getRequestDispatcher("exam.jsp").forward(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		HttpSession session = request.getSession(false);
		if (session == null || session.getAttribute("student") == null) {
			response.sendRedirect("student-login.jsp?error=auth_required");
			return;
		}

		Student student = (Student) session.getAttribute("student");
		List<Question> questions = questionDAO.getAllQuestion();
		List<ExamReviewItem> reviewItems = new ArrayList<>();

		int correctCount = 0;
		int wrongCount = 0;
		int unansweredCount = 0;

		for (Question q : questions) {
			String rawAnswer = request.getParameter("q_" + q.getId());
			String selected = rawAnswer == null ? "" : rawAnswer.trim().toUpperCase();
			String expected = q.getCorr_a() == null ? "" : q.getCorr_a().trim().toUpperCase();

			boolean isCorrect = false;
			if (selected.isEmpty()) {
				unansweredCount++;
			} else if (selected.equals(expected)) {
				correctCount++;
				isCorrect = true;
			} else {
				wrongCount++;
			}
			reviewItems.add(new ExamReviewItem(q, selected, isCorrect));
		}

		int totalQuestions = questions.size();
		if (totalQuestions > 0) {
			resultDAO.saveResult(student.getId(), correctCount, totalQuestions);
		}

		session.setAttribute("lastScore", correctCount);
		session.setAttribute("lastTotal", totalQuestions);
		session.setAttribute("lastCorrect", correctCount);
		session.setAttribute("lastWrong", wrongCount);
		session.setAttribute("lastUnanswered", unansweredCount);
		session.setAttribute("lastReviewItems", reviewItems);

		response.sendRedirect("result.jsp");
	}
}
