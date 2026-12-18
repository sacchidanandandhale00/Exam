<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.exam.dao.QuestionDAO, com.exam.dao.ResultDAO, com.exam.model.Result, com.exam.model.Student, com.exam.util.HtmlUtil, java.util.List, java.text.SimpleDateFormat" %>
<%
	Student student = (Student) session.getAttribute("student");
	if (student == null) {
		response.sendRedirect("student-login.jsp?error=auth_required");
		return;
	}

	QuestionDAO questionDAO = new QuestionDAO();
	ResultDAO resultDAO = new ResultDAO();
	int questionCount = questionDAO.getAllQuestion().size();
	List<Result> results = resultDAO.getResultsByStudent(student.getId());

	double bestPct = 0.0;
	double sumPct = 0.0;
	for (Result r : results) {
		double pct = r.getPercentage();
		if (pct > bestPct) {
			bestPct = pct;
		}
		sumPct += pct;
	}
	double avgPct = results.isEmpty() ? 0.0 : (sumPct / results.size());
	SimpleDateFormat sdf = new SimpleDateFormat("dd MMM yyyy, hh:mm a");
%>
<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>Student Dashboard - ExamPortal</title>
	<link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
	<nav class="navbar">
		<div class="navbar-inner">
			<a href="index.jsp" class="brand">
				<span class="brand-mark">EX</span>
				<span>ExamPortal</span>
			</a>
			<div class="nav-links">
				<span class="nav-user"><%= HtmlUtil.escape(student.getName()) %> (<%= HtmlUtil.escape(student.getEmail()) %>)</span>
				<a href="student-exam" class="btn btn-primary btn-sm">Start Exam</a>
				<a href="student-auth?action=logout" class="btn btn-secondary btn-sm">Logout</a>
			</div>
		</div>
	</nav>

	<main class="container">
		<div class="card mb-3">
			<div class="card-header" style="margin-bottom: 0;">
				<div>
					<h1 class="card-title">Welcome, <%= HtmlUtil.escape(student.getName()) %></h1>
					<p class="card-subtitle">
						<% if (questionCount > 0) { %>
							The exam contains <strong><%= questionCount %></strong> multiple-choice question<%= questionCount == 1 ? "" : "s" %>.
							Estimated duration: <strong><%= Math.max(5, questionCount) %> minutes</strong>.
						<% } else { %>
							No exam questions are available yet. Please check back once an administrator adds questions.
						<% } %>
					</p>
				</div>
				<div>
					<% if (questionCount > 0) { %>
						<a href="student-exam" class="btn btn-primary">Start Online Exam</a>
					<% } else { %>
						<span class="badge badge-warning">No Questions Available</span>
					<% } %>
				</div>
			</div>
		</div>

		<div class="grid-4 mb-3">
			<div class="stat-card">
				<div class="stat-label">Available Questions</div>
				<div class="stat-value"><%= questionCount %></div>
			</div>
			<div class="stat-card">
				<div class="stat-label">Exams Attempted</div>
				<div class="stat-value"><%= results.size() %></div>
			</div>
			<div class="stat-card">
				<div class="stat-label">Best Score</div>
				<div class="stat-value"><%= String.format("%.0f%%", bestPct) %></div>
			</div>
			<div class="stat-card">
				<div class="stat-label">Average Score</div>
				<div class="stat-value"><%= String.format("%.0f%%", avgPct) %></div>
			</div>
		</div>

		<div class="card">
			<div class="card-header">
				<div>
					<h2 class="card-title">Your Attempt History</h2>
					<p class="card-subtitle">All completed exam submissions and scores</p>
				</div>
			</div>

			<% if (results.isEmpty()) { %>
				<div class="alert alert-info" style="margin-bottom: 0;">
					You haven't taken an exam yet. Click <strong>Start Online Exam</strong> above when you're ready!
				</div>
			<% } else { %>
				<div class="table-responsive">
					<table class="table">
						<thead>
							<tr>
								<th>Attempt</th>
								<th>Score</th>
								<th>Percentage</th>
								<th>Status</th>
								<th>Submitted At</th>
							</tr>
						</thead>
						<tbody>
							<%
								int idx = results.size();
								for (Result r : results) {
									double pct = r.getPercentage();
									boolean passed = pct >= 50.0;
							%>
							<tr>
								<td>#<%= idx-- %></td>
								<td><strong><%= r.getScore() %></strong> / <%= r.getTotalQuestions() %></td>
								<td style="min-width: 160px;">
									<div style="display: flex; align-items: center; gap: 0.6rem;">
										<div class="progress-bar-wrap">
											<div class="progress-bar-fill" style="width: <%= String.format("%.0f", pct) %>%; background: <%= passed ? "var(--success)" : "var(--danger)" %>;"></div>
										</div>
										<span><%= String.format("%.1f%%", pct) %></span>
									</div>
								</td>
								<td>
									<span class="badge <%= passed ? "badge-success" : "badge-danger" %>">
										<%= passed ? "PASS" : "NEEDS PRACTICE" %>
									</span>
								</td>
								<td class="text-muted">
									<%= r.getSubmittedAt() != null ? sdf.format(r.getSubmittedAt()) : "-" %>
								</td>
							</tr>
							<% } %>
						</tbody>
					</table>
				</div>
			<% } %>
		</div>
	</main>

	<footer class="footer">
		Online Examination System
	</footer>
</body>
</html>
