<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.exam.model.Student, com.exam.util.HtmlUtil" %>
<%
	Student student = (Student) session.getAttribute("student");
	String adminUser = (String) session.getAttribute("adminUser");
%>
<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>Online Exam Portal</title>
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
				<% if (student != null) { %>
					<span class="nav-user">Student: <%= HtmlUtil.escape(student.getName()) %></span>
					<a href="student-dashboard.jsp" class="btn btn-primary btn-sm">Student Dashboard</a>
					<a href="student-auth?action=logout" class="btn btn-secondary btn-sm">Logout</a>
				<% } else if (adminUser != null) { %>
					<span class="nav-user">Admin: <%= HtmlUtil.escape(adminUser) %></span>
					<a href="admin-dashboard.jsp" class="btn btn-primary btn-sm">Admin Dashboard</a>
					<a href="admin-login?action=logout" class="btn btn-secondary btn-sm">Logout</a>
				<% } else { %>
					<a href="student-login.jsp" class="btn btn-secondary btn-sm">Student Login</a>
					<a href="student-register.jsp" class="btn btn-primary btn-sm">Register</a>
					<a href="admin-login.jsp" class="btn btn-secondary btn-sm">Admin</a>
				<% } %>
			</div>
		</div>
	</nav>

	<main class="container">
		<section class="hero">
			<span class="hero-badge">ONLINE EXAMINATION SYSTEM</span>
			<h1>Test Your Knowledge with Instant Evaluation</h1>
			<p>
				A complete web-based examination platform for students and administrators.
				Take timed multiple-choice exams, review detailed answers immediately, and manage the question bank effortlessly.
			</p>
			<div class="hero-actions">
				<% if (student != null) { %>
					<a href="student-dashboard.jsp" class="btn btn-white">Go to Student Dashboard</a>
					<a href="student-exam" class="btn btn-outline-white">Start Exam Now</a>
				<% } else { %>
					<a href="student-login.jsp" class="btn btn-white">Student Login</a>
					<a href="student-register.jsp" class="btn btn-outline-white">Create Student Account</a>
				<% } %>
				<a href="admin-login.jsp" class="btn btn-outline-white">Admin Console</a>
			</div>
		</section>

		<div class="grid-3">
			<div class="card">
				<span class="badge badge-primary mb-1">For Students</span>
				<h2 class="card-title">Timed Exam Interface</h2>
				<p class="card-subtitle mt-1">
					Navigate smoothly across questions with a live countdown timer, question palette tracker, and auto-submit protection.
				</p>
			</div>
			<div class="card">
				<span class="badge badge-success mb-1">Instant Results</span>
				<h2 class="card-title">Detailed Answer Review</h2>
				<p class="card-subtitle mt-1">
					View your score, accuracy percentage, and question-by-question feedback right after submitting, plus full attempt history.
				</p>
			</div>
			<div class="card">
				<span class="badge badge-warning mb-1">For Admins</span>
				<h2 class="card-title">Question &amp; Result Control</h2>
				<p class="card-subtitle mt-1">
					Add, edit, search, and remove multiple-choice questions while monitoring registered students and all exam submissions.
				</p>
			</div>
		</div>
	</main>

	<footer class="footer">
		Online Examination System &middot; Built with Jakarta Servlets, JSP &amp; MySQL
	</footer>
</body>
</html>
