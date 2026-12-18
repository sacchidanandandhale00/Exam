<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.exam.dao.QuestionDAO, com.exam.dao.ResultDAO, com.exam.dao.StudentDAO, com.exam.model.Question, com.exam.model.Result, com.exam.model.Student, com.exam.util.HtmlUtil, java.util.List, java.text.SimpleDateFormat" %>
<%
	String adminUser = (String) session.getAttribute("adminUser");
	if (adminUser == null) {
		response.sendRedirect("admin-login.jsp?error=auth_required");
		return;
	}

	QuestionDAO questionDAO = new QuestionDAO();
	ResultDAO resultDAO = new ResultDAO();
	StudentDAO studentDAO = new StudentDAO();

	List<Question> questions = questionDAO.getAllQuestion();
	List<Result> results = resultDAO.getAllResults();
	List<Student> students = studentDAO.getAllStudents();

	Question editQuestion = null;
	String editIdParam = request.getParameter("editId");
	if (editIdParam != null && !editIdParam.trim().isEmpty()) {
		try {
			editQuestion = questionDAO.getQuestionById(Integer.parseInt(editIdParam.trim()));
		} catch (NumberFormatException ignored) {
		}
	}

	double totalPct = 0.0;
	for (Result r : results) {
		totalPct += r.getPercentage();
	}
	double avgScorePct = results.isEmpty() ? 0.0 : (totalPct / results.size());

	String msg = request.getParameter("msg");
	String error = request.getParameter("error");
	SimpleDateFormat sdf = new SimpleDateFormat("dd MMM yyyy, hh:mm a");
%>
<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>Admin Dashboard - ExamPortal</title>
	<link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
	<nav class="navbar">
		<div class="navbar-inner">
			<a href="index.jsp" class="brand">
				<span class="brand-mark">EX</span>
				<span>ExamPortal Admin</span>
			</a>
			<div class="nav-links">
				<span class="nav-user">Admin: <%= HtmlUtil.escape(adminUser) %></span>
				<a href="index.jsp" class="btn btn-secondary btn-sm">Portal Home</a>
				<a href="admin-login?action=logout" class="btn btn-secondary btn-sm">Logout</a>
			</div>
		</div>
	</nav>

	<main class="container">
		<% if ("added".equals(msg)) { %>
			<div class="alert alert-success">Question added to the exam bank successfully.</div>
		<% } else if ("updated".equals(msg)) { %>
			<div class="alert alert-success">Question updated successfully.</div>
		<% } else if ("deleted".equals(msg)) { %>
			<div class="alert alert-success">Question deleted successfully.</div>
		<% } %>

		<% if ("invalid_fields".equals(error)) { %>
			<div class="alert alert-danger">Please fill out the question, all four options, and a valid correct option (A-D).</div>
		<% } else if ("db_error".equals(error)) { %>
			<div class="alert alert-danger">Database operation failed. Verify MySQL is running and check server logs.</div>
		<% } else if (error != null) { %>
			<div class="alert alert-danger">Action could not be completed.</div>
		<% } %>

		<div class="grid-4 mb-3">
			<div class="stat-card">
				<div class="stat-label">Total Questions</div>
				<div class="stat-value"><%= questions.size() %></div>
			</div>
			<div class="stat-card">
				<div class="stat-label">Registered Students</div>
				<div class="stat-value"><%= students.size() %></div>
			</div>
			<div class="stat-card">
				<div class="stat-label">Exam Submissions</div>
				<div class="stat-value"><%= results.size() %></div>
			</div>
			<div class="stat-card">
				<div class="stat-label">Overall Avg Score</div>
				<div class="stat-value"><%= String.format("%.0f%%", avgScorePct) %></div>
			</div>
		</div>

		<div class="tabs">
			<button type="button" class="tab-btn active" data-tab-target="tab-questions">Manage Questions (<%= questions.size() %>)</button>
			<button type="button" class="tab-btn" data-tab-target="tab-results">Student Results (<%= results.size() %>)</button>
			<button type="button" class="tab-btn" data-tab-target="tab-students">Registered Students (<%= students.size() %>)</button>
		</div>

		<!-- Questions Tab -->
		<section id="tab-questions" class="tab-panel active">
			<div class="card mb-3">
				<div class="card-header">
					<div>
						<h2 class="card-title"><%= editQuestion != null ? ("Edit Question #" + editQuestion.getId()) : "Add New Question" %></h2>
						<p class="card-subtitle">Enter the prompt, four options (A-D), and select the correct option.</p>
					</div>
					<% if (editQuestion != null) { %>
						<a href="admin-dashboard.jsp" class="btn btn-secondary btn-sm">Cancel Edit</a>
					<% } %>
				</div>

				<form action="question" method="post">
					<input type="hidden" name="action" value="<%= editQuestion != null ? "update" : "add" %>">
					<% if (editQuestion != null) { %>
						<input type="hidden" name="id" value="<%= editQuestion.getId() %>">
					<% } %>

					<div class="form-group">
						<label class="form-label" for="que">Question Text</label>
						<textarea class="form-control" id="que" name="que" placeholder="Type the exam question here..." required><%= editQuestion != null ? HtmlUtil.escape(editQuestion.getQue()) : "" %></textarea>
					</div>

					<div class="grid-2">
						<div class="form-group">
							<label class="form-label" for="op_a">Option A</label>
							<input class="form-control" type="text" id="op_a" name="op_a" value="<%= editQuestion != null ? HtmlUtil.escape(editQuestion.getOp_a()) : "" %>" required>
						</div>
						<div class="form-group">
							<label class="form-label" for="op_b">Option B</label>
							<input class="form-control" type="text" id="op_b" name="op_b" value="<%= editQuestion != null ? HtmlUtil.escape(editQuestion.getOp_b()) : "" %>" required>
						</div>
						<div class="form-group">
							<label class="form-label" for="op_c">Option C</label>
							<input class="form-control" type="text" id="op_c" name="op_c" value="<%= editQuestion != null ? HtmlUtil.escape(editQuestion.getOp_c()) : "" %>" required>
						</div>
						<div class="form-group">
							<label class="form-label" for="op_d">Option D</label>
							<input class="form-control" type="text" id="op_d" name="op_d" value="<%= editQuestion != null ? HtmlUtil.escape(editQuestion.getOp_d()) : "" %>" required>
						</div>
					</div>

					<div style="display: flex; align-items: flex-end; justify-content: space-between; gap: 1rem; flex-wrap: wrap;">
						<div class="form-group" style="min-width: 220px; margin-bottom: 0;">
							<label class="form-label" for="corr_a">Correct Answer</label>
							<% String currentAns = editQuestion != null && editQuestion.getCorr_a() != null ? editQuestion.getCorr_a().trim().toUpperCase() : "A"; %>
							<select class="form-control" id="corr_a" name="corr_a" required>
								<option value="A" <%= "A".equals(currentAns) ? "selected" : "" %>>Option A</option>
								<option value="B" <%= "B".equals(currentAns) ? "selected" : "" %>>Option B</option>
								<option value="C" <%= "C".equals(currentAns) ? "selected" : "" %>>Option C</option>
								<option value="D" <%= "D".equals(currentAns) ? "selected" : "" %>>Option D</option>
							</select>
						</div>

						<button type="submit" class="btn btn-primary">
							<%= editQuestion != null ? "Save Changes" : "Add Question" %>
						</button>
					</div>
				</form>
			</div>

			<div class="card">
				<div class="card-header">
					<div>
						<h2 class="card-title">Question Bank</h2>
						<p class="card-subtitle">All active questions included in student exams</p>
					</div>
					<input type="search" class="form-control" style="max-width: 280px;" placeholder="Search questions..." data-filter-list="#questionBankList" data-filter-item=".question-bank-item">
				</div>

				<div id="questionBankList">
					<% if (questions.isEmpty()) { %>
						<div class="alert alert-info" style="margin-bottom: 0;">No questions added yet. Use the form above to add your first question.</div>
					<% } else { %>
						<%
							int qNum = 1;
							for (Question q : questions) {
								String ans = q.getCorr_a() == null ? "" : q.getCorr_a().trim().toUpperCase();
						%>
							<div class="question-bank-item">
								<div style="display: flex; justify-content: space-between; align-items: flex-start; gap: 1rem; flex-wrap: wrap;">
									<div>
										<span class="badge badge-primary" style="margin-right: 0.4rem;">#<%= qNum++ %> (ID <%= q.getId() %>)</span>
										<strong><%= HtmlUtil.escape(q.getQue()) %></strong>
									</div>
									<div style="display: flex; gap: 0.45rem; flex-shrink: 0;">
										<a href="admin-dashboard.jsp?editId=<%= q.getId() %>" class="btn btn-secondary btn-sm">Edit</a>
										<form action="question" method="post" style="display: inline;" onsubmit="return confirm('Delete question #<%= q.getId() %>?');">
											<input type="hidden" name="action" value="delete">
											<input type="hidden" name="id" value="<%= q.getId() %>">
											<button type="submit" class="btn btn-danger btn-sm">Delete</button>
										</form>
									</div>
								</div>

								<div class="question-options-grid">
									<div class="option-pill <%= "A".equals(ans) ? "is-answer" : "" %>"><strong>A.</strong> <%= HtmlUtil.escape(q.getOp_a()) %></div>
									<div class="option-pill <%= "B".equals(ans) ? "is-answer" : "" %>"><strong>B.</strong> <%= HtmlUtil.escape(q.getOp_b()) %></div>
									<div class="option-pill <%= "C".equals(ans) ? "is-answer" : "" %>"><strong>C.</strong> <%= HtmlUtil.escape(q.getOp_c()) %></div>
									<div class="option-pill <%= "D".equals(ans) ? "is-answer" : "" %>"><strong>D.</strong> <%= HtmlUtil.escape(q.getOp_d()) %></div>
								</div>
							</div>
						<% } %>
					<% } %>
				</div>
			</div>
		</section>

		<!-- Results Tab -->
		<section id="tab-results" class="tab-panel">
			<div class="card">
				<div class="card-header">
					<div>
						<h2 class="card-title">All Student Exam Results</h2>
						<p class="card-subtitle">Recent submissions across all registered students</p>
					</div>
					<input type="search" class="form-control" style="max-width: 280px;" placeholder="Filter by student..." data-filter-list="#resultsTableBody" data-filter-item="tr">
				</div>

				<% if (results.isEmpty()) { %>
					<div class="alert alert-info" style="margin-bottom: 0;">No exam attempts recorded yet.</div>
				<% } else { %>
					<div class="table-responsive">
						<table class="table">
							<thead>
								<tr>
									<th>Student</th>
									<th>Email</th>
									<th>Score</th>
									<th>Percentage</th>
									<th>Status</th>
									<th>Submitted At</th>
								</tr>
							</thead>
							<tbody id="resultsTableBody">
								<%
									for (Result r : results) {
										double pct = r.getPercentage();
										boolean passed = pct >= 50.0;
								%>
									<tr>
										<td><strong><%= HtmlUtil.escape(r.getStudentName()) %></strong></td>
										<td class="text-muted"><%= HtmlUtil.escape(r.getStudentEmail()) %></td>
										<td><%= r.getScore() %> / <%= r.getTotalQuestions() %></td>
										<td><%= String.format("%.1f%%", pct) %></td>
										<td>
											<span class="badge <%= passed ? "badge-success" : "badge-danger" %>">
												<%= passed ? "PASS" : "FAIL" %>
											</span>
										</td>
										<td class="text-muted"><%= r.getSubmittedAt() != null ? sdf.format(r.getSubmittedAt()) : "-" %></td>
									</tr>
								<% } %>
							</tbody>
						</table>
					</div>
				<% } %>
			</div>
		</section>

		<!-- Students Tab -->
		<section id="tab-students" class="tab-panel">
			<div class="card">
				<div class="card-header">
					<div>
						<h2 class="card-title">Registered Students</h2>
						<p class="card-subtitle">All student accounts in the database</p>
					</div>
					<input type="search" class="form-control" style="max-width: 280px;" placeholder="Search students..." data-filter-list="#studentsTableBody" data-filter-item="tr">
				</div>

				<% if (students.isEmpty()) { %>
					<div class="alert alert-info" style="margin-bottom: 0;">No students have registered yet.</div>
				<% } else { %>
					<div class="table-responsive">
						<table class="table">
							<thead>
								<tr>
									<th>ID</th>
									<th>Full Name</th>
									<th>Email</th>
									<th>Registered On</th>
								</tr>
							</thead>
							<tbody id="studentsTableBody">
								<% for (Student s : students) { %>
									<tr>
										<td>#<%= s.getId() %></td>
										<td><strong><%= HtmlUtil.escape(s.getName()) %></strong></td>
										<td><%= HtmlUtil.escape(s.getEmail()) %></td>
										<td class="text-muted"><%= s.getCreatedAt() != null ? sdf.format(s.getCreatedAt()) : "-" %></td>
									</tr>
								<% } %>
							</tbody>
						</table>
					</div>
				<% } %>
			</div>
		</section>
	</main>

	<footer class="footer">
		Online Examination System
	</footer>

	<script src="assets/js/app.js"></script>
</body>
</html>
