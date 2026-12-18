<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.exam.util.HtmlUtil" %>
<%
	if (session.getAttribute("student") != null) {
		response.sendRedirect("student-dashboard.jsp");
		return;
	}
	String error = (String) request.getAttribute("error");
	String errorParam = request.getParameter("error");
	String msgParam = request.getParameter("msg");
%>
<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>Student Login - ExamPortal</title>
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
				<a href="student-register.jsp" class="btn btn-primary btn-sm">Register</a>
				<a href="admin-login.jsp" class="btn btn-secondary btn-sm">Admin Login</a>
			</div>
		</div>
	</nav>

	<main class="container">
		<div class="auth-wrapper">
			<div class="card">
				<div class="mb-2">
					<h1 class="card-title">Student Login</h1>
					<p class="card-subtitle">Sign in to start your exam and view past results.</p>
				</div>

				<% if ("registered".equals(msgParam)) { %>
					<div class="alert alert-success">Account created successfully! Please sign in below.</div>
				<% } else if ("logged_out".equals(msgParam)) { %>
					<div class="alert alert-info">You have been logged out.</div>
				<% } %>

				<% if ("auth_required".equals(errorParam)) { %>
					<div class="alert alert-warning">Please sign in as a student to continue.</div>
				<% } else if (error != null) { %>
					<div class="alert alert-danger"><%= HtmlUtil.escape(error) %></div>
				<% } %>

				<form action="student-auth" method="post">
					<input type="hidden" name="action" value="login">
					<div class="form-group">
						<label class="form-label" for="email">Email Address</label>
						<input class="form-control" type="email" id="email" name="email" placeholder="student@example.com" required autofocus>
					</div>
					<div class="form-group">
						<label class="form-label" for="password">Password</label>
						<input class="form-control" type="password" id="password" name="password" placeholder="Enter your password" required>
					</div>
					<button type="submit" class="btn btn-primary btn-block mt-2">Sign In</button>
				</form>

				<p class="text-center text-muted mt-3" style="font-size: 0.9rem;">
					New student? <a href="student-register.jsp">Create an account</a>
				</p>
			</div>
		</div>
	</main>

	<footer class="footer">
		Online Examination System
	</footer>
</body>
</html>
