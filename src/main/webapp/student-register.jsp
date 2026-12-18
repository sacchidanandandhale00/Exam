<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.exam.util.HtmlUtil" %>
<%
	if (session.getAttribute("student") != null) {
		response.sendRedirect("student-dashboard.jsp");
		return;
	}
	String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>Student Registration - ExamPortal</title>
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
				<a href="index.jsp" class="btn btn-secondary btn-sm">Home</a>
				<a href="student-login.jsp" class="btn btn-primary btn-sm">Student Login</a>
			</div>
		</div>
	</nav>

	<main class="container">
		<div class="auth-wrapper">
			<div class="card">
				<div class="mb-2">
					<h1 class="card-title">Student Registration</h1>
					<p class="card-subtitle">Create your student profile to take online exams.</p>
				</div>

				<% if (error != null) { %>
					<div class="alert alert-danger"><%= HtmlUtil.escape(error) %></div>
				<% } %>

				<form action="student-auth" method="post">
					<input type="hidden" name="action" value="register">
					<div class="form-group">
						<label class="form-label" for="name">Full Name</label>
						<input class="form-control" type="text" id="name" name="name" placeholder="Enter your full name" required autofocus>
					</div>
					<div class="form-group">
						<label class="form-label" for="email">Email Address</label>
						<input class="form-control" type="email" id="email" name="email" placeholder="student@example.com" required>
					</div>
					<div class="form-group">
						<label class="form-label" for="password">Password</label>
						<input class="form-control" type="password" id="password" name="password" minlength="4" placeholder="At least 4 characters" required>
					</div>
					<div class="form-group">
						<label class="form-label" for="confirmPassword">Confirm Password</label>
						<input class="form-control" type="password" id="confirmPassword" name="confirmPassword" minlength="4" placeholder="Re-enter password" required>
					</div>
					<button type="submit" class="btn btn-primary btn-block mt-2">Create Account</button>
				</form>

				<p class="text-center text-muted mt-3" style="font-size: 0.9rem;">
					Already registered? <a href="student-login.jsp">Sign in here</a>
				</p>
			</div>
		</div>
	</main>

	<footer class="footer">
		Online Examination System
	</footer>
</body>
</html>
