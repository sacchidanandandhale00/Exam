<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.exam.dao.QuestionDAO, com.exam.model.Question, com.exam.model.Student, com.exam.util.HtmlUtil, java.util.List" %>
<%
	Student student = (Student) session.getAttribute("student");
	if (student == null) {
		response.sendRedirect("student-login.jsp?error=auth_required");
		return;
	}

	@SuppressWarnings("unchecked")
	List<Question> questions = (List<Question>) request.getAttribute("questions");
	if (questions == null) {
		questions = new QuestionDAO().getAllQuestion();
	}

	int totalQuestions = questions.size();
	int durationMinutes = Math.max(5, totalQuestions);
	int durationSeconds = durationMinutes * 60;
%>
<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>Online Exam - ExamPortal</title>
	<link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
	<nav class="navbar">
		<div class="navbar-inner">
			<a href="student-dashboard.jsp" class="brand">
				<span class="brand-mark">EX</span>
				<span>ExamPortal</span>
			</a>
			<div class="nav-links">
				<span class="nav-user">Candidate: <%= HtmlUtil.escape(student.getName()) %></span>
				<a href="student-dashboard.jsp" class="btn btn-secondary btn-sm">Back to Dashboard</a>
			</div>
		</div>
	</nav>

	<main class="container">
		<% if (totalQuestions == 0) { %>
			<div class="card text-center" style="max-width: 620px; margin: 2rem auto;">
				<h1 class="card-title">No Questions Available</h1>
				<p class="card-subtitle mt-1 mb-3">
					There are currently no questions in the exam bank. Please ask an administrator to add questions first.
				</p>
				<a href="student-dashboard.jsp" class="btn btn-primary">Return to Dashboard</a>
			</div>
		<% } else { %>
			<form id="examForm" action="student-exam" method="post"
				data-total-questions="<%= totalQuestions %>"
				data-duration-seconds="<%= durationSeconds %>">

				<div class="exam-layout">
					<div>
						<%
							int num = 1;
							for (Question q : questions) {
						%>
						<div class="question-card" id="question-<%= q.getId() %>" data-question-id="<%= q.getId() %>">
							<div class="question-title">
								<span class="badge badge-primary" style="margin-right: 0.45rem;">Q<%= num %></span>
								<%= HtmlUtil.escape(q.getQue()) %>
							</div>

							<div class="option-list">
								<label class="option-item">
									<input type="radio" name="q_<%= q.getId() %>" value="A">
									<span class="option-key">A</span>
									<span><%= HtmlUtil.escape(q.getOp_a()) %></span>
								</label>
								<label class="option-item">
									<input type="radio" name="q_<%= q.getId() %>" value="B">
									<span class="option-key">B</span>
									<span><%= HtmlUtil.escape(q.getOp_b()) %></span>
								</label>
								<label class="option-item">
									<input type="radio" name="q_<%= q.getId() %>" value="C">
									<span class="option-key">C</span>
									<span><%= HtmlUtil.escape(q.getOp_c()) %></span>
								</label>
								<label class="option-item">
									<input type="radio" name="q_<%= q.getId() %>" value="D">
									<span class="option-key">D</span>
									<span><%= HtmlUtil.escape(q.getOp_d()) %></span>
								</label>
							</div>
						</div>
						<%
								num++;
							}
						%>
					</div>

					<aside class="exam-sidebar">
						<div class="card">
							<div class="timer-box">
								<div class="timer-label">Time Remaining</div>
								<div id="examTimer" class="timer-value"><%= String.format("%02d:00", durationMinutes) %></div>
							</div>

							<div style="display: flex; justify-content: space-between; align-items: center; font-size: 0.9rem;">
								<span class="text-muted">Answered</span>
								<strong id="answeredCount">0 / <%= totalQuestions %></strong>
							</div>

							<div class="palette-grid">
								<%
									int pNum = 1;
									for (Question q : questions) {
								%>
									<button type="button" class="palette-btn" data-palette-id="<%= q.getId() %>"><%= pNum++ %></button>
								<% } %>
							</div>

							<button type="submit" class="btn btn-success btn-block">Submit Exam</button>
							<p class="text-muted mt-2" style="font-size: 0.8rem; text-align: center;">
								Exam auto-submits automatically when the timer reaches 00:00.
							</p>
						</div>
					</aside>
				</div>
			</form>
		<% } %>
	</main>

	<footer class="footer">
		Online Examination System
	</footer>

	<script src="assets/js/app.js"></script>
</body>
</html>
