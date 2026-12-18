<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.exam.util.HtmlUtil" %>
<%
	if (session.getAttribute("adminUser") != null) {
		response.sendRedirect("admin-dashboard.jsp");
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
	<title>Admin Login - ExamPortal</title>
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
				<a href="student-login.jsp" class="btn btn-primary btn-sm">Student Portal</a>
			</div>
		</div>
	</nav>

	<main class="container">
		<div class="auth-wrapper">
			<div class="card">
				<div class="mb-2">
					<span class="badge badge-warning mb-1">ADMINISTRATION</span>
					<h1 class="card-title">Admin Console Login</h1>
					<p class="card-subtitle">Sign in to manage exam questions, students, and results.</p>
				</div>

				<% if ("logged_out".equals(msgParam)) { %>
					<div class="alert alert-info">Admin session closed successfully.</div>
				<% } %>

				<% if ("auth_required".equals(errorParam)) { %>
					<div class="alert alert-warning">Admin authentication is required to access the dashboard.</div>
				<% } else if (error != null) { %>
					<div class="alert alert-danger"><%= HtmlUtil.escape(error) %></div>
				<% } %>

				<form action="admin-login" method="post">
					<div class="form-group">
						<label class="form-label" for="username">Username</label>
						<input class="form-control" type="text" id="username" name="username" placeholder="admin" required autofocus>
					</div>
					<div class="form-group">
						<label class="form-label" for="password">Password</label>
						<input class="form-control" type="password" id="password" name="password" placeholder="Enter admin password" required>
					</div>
					<button type="submit" class="btn btn-primary btn-block mt-2">Sign In to Console</button>
				</form>

				<div class="alert alert-info mt-3" style="margin-bottom: 0; font-size: 0.85rem;">
					Default seeded credentials: <strong>admin</strong> / <strong>admin123</strong>
				</div>
			</div>
		</div>
	</main>

	<footer class="footer">
		Online Examination System
	</footer>
</body>
</html>
