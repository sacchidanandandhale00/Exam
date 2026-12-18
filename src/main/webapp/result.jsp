<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.exam.model.ExamReviewItem, com.exam.model.Question, com.exam.model.Student, com.exam.util.HtmlUtil, java.util.List" %>
<%
	Student student = (Student) session.getAttribute("student");
	if (student == null) {
		response.sendRedirect("student-login.jsp?error=auth_required");
		return;
	}

	Integer scoreObj = (Integer) session.getAttribute("lastScore");
	Integer totalObj = (Integer) session.getAttribute("lastTotal");
	Integer correctObj = (Integer) session.getAttribute("lastCorrect");
	Integer wrongObj = (Integer) session.getAttribute("lastWrong");
	Integer unansweredObj = (Integer) session.getAttribute("lastUnanswered");

	@SuppressWarnings("unchecked")
	List<ExamReviewItem> reviewItems = (List<ExamReviewItem>) session.getAttribute("lastReviewItems");

	if (scoreObj == null || totalObj == null) {
		response.sendRedirect("student-dashboard.jsp");
		return;
	}

	int score = scoreObj;
	int total = totalObj;
	int correct = correctObj != null ? correctObj : score;
	int wrong = wrongObj != null ? wrongObj : 0;
	int unanswered = unansweredObj != null ? unansweredObj : 0;
	double pct = total > 0 ? (score * 100.0) / total : 0.0;
	boolean passed = pct >= 50.0;
%>
<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>Exam Result - ExamPortal</title>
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
				<span class="nav-user"><%= HtmlUtil.escape(student.getName()) %></span>
				<a href="student-dashboard.jsp" class="btn btn-secondary btn-sm">Dashboard</a>
				<a href="student-auth?action=logout" class="btn btn-secondary btn-sm">Logout</a>
			</div>
		</div>
	</nav>

	<main class="container">
		<div class="card mb-3">
			<div class="card-header" style="margin-bottom: 1rem;">
				<div>
					<span class="badge <%= passed ? "badge-success" : "badge-danger" %> mb-1">
						<%= passed ? "PASSED" : "NEEDS IMPROVEMENT" %>
					</span>
					<h1 class="card-title">Exam Completed</h1>
					<p class="card-subtitle">Here is your performance breakdown, <%= HtmlUtil.escape(student.getName()) %>.</p>
				</div>
				<div style="display: flex; gap: 0.6rem; flex-wrap: wrap;">
					<a href="student-exam" class="btn btn-primary">Retake Exam</a>
					<a href="student-dashboard.jsp" class="btn btn-secondary">Back to Dashboard</a>
				</div>
			</div>

			<div class="grid-4">
				<div class="stat-card">
					<div class="stat-label">Final Score</div>
					<div class="stat-value"><%= score %> / <%= total %></div>
				</div>
				<div class="stat-card">
					<div class="stat-label">Percentage</div>
					<div class="stat-value" style="color: <%= passed ? "var(--success)" : "var(--danger)" %>;"><%= String.format("%.1f%%", pct) %></div>
				</div>
				<div class="stat-card">
					<div class="stat-label">Correct Answers</div>
					<div class="stat-value" style="color: var(--success);"><%= correct %></div>
				</div>
				<div class="stat-card">
					<div class="stat-label">Wrong / Skipped</div>
					<div class="stat-value" style="color: var(--danger);"><%= wrong %> <span style="font-size: 1rem; color: var(--text-light);">(<%= unanswered %> skipped)</span></div>
				</div>
			</div>
		</div>

		<% if (reviewItems != null && !reviewItems.isEmpty()) { %>
			<div class="card">
				<div class="card-header">
					<div>
						<h2 class="card-title">Answer Review</h2>
						<p class="card-subtitle">Compare your selected answers with the correct solutions</p>
					</div>
				</div>

				<%
					int idx = 1;
					for (ExamReviewItem item : reviewItems) {
						Question q = item.getQuestion();
						String selected = item.getSelectedOption() == null ? "" : item.getSelectedOption();
						String correctOpt = q.getCorr_a() == null ? "" : q.getCorr_a().trim().toUpperCase();
						String statusClass = item.isCorrect() ? "badge-success" : (selected.isEmpty() ? "badge-warning" : "badge-danger");
						String statusLabel = item.isCorrect() ? "Correct" : (selected.isEmpty() ? "Unanswered" : "Incorrect");
				%>
					<div class="question-bank-item">
						<div style="display: flex; justify-content: space-between; align-items: flex-start; gap: 0.75rem; flex-wrap: wrap;">
							<strong>Q<%= idx++ %>. <%= HtmlUtil.escape(q.getQue()) %></strong>
							<span class="badge <%= statusClass %>"><%= statusLabel %></span>
						</div>

						<div class="question-options-grid">
							<%
								String[] keys = {"A", "B", "C", "D"};
								String[] vals = {q.getOp_a(), q.getOp_b(), q.getOp_c(), q.getOp_d()};
								for (int i = 0; i < 4; i++) {
									boolean isCorrectOpt = keys[i].equals(correctOpt);
									boolean isSelectedOpt = keys[i].equals(selected);
									String cls = "option-pill";
									if (isCorrectOpt) {
										cls += " option-correct";
									} else if (isSelectedOpt) {
										cls += " option-wrong";
									}
							%>
								<div class="<%= cls %>">
									<strong><%= keys[i] %>.</strong> <%= HtmlUtil.escape(vals[i]) %>
									<% if (isCorrectOpt) { %>
										<span style="float: right;">&#10003; Correct</span>
									<% } else if (isSelectedOpt) { %>
										<span style="float: right;">Your pick</span>
									<% } %>
								</div>
							<% } %>
						</div>
					</div>
				<% } %>
			</div>
		<% } %>
	</main>

	<footer class="footer">
		Online Examination System
	</footer>
</body>
</html>
