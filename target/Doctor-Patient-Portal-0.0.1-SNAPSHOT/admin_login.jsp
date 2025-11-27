<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login</title>

<!-- Bootstrap CSS -->
<%@include file="component/allcss.jsp"%>

<!-- Custom CSS for this page -->
<style type="text/css">
.my-card {
	box-shadow: 0px 0px 10px 1px maroon;
}
</style>

</head>
<body>
	<!-- Navbar -->
	<%@include file="component/navbar.jsp"%>
	<!-- End Navbar -->

	<!-- Admin Login -->
	<div class="container p-5">
		<div class="row">
			<div class="col-md-4 offset-md-4">
				<div class="card my-card">
					<div class="card-header text-center text-white my-bg-color">
						<p class="fs-4 text-center text-white mt-2">
							<i class="fa fa-universal-access"></i> Admin Login
						</p>
					</div>
					<div class="card-body">

						<!-- Success Message -->
						<%
							String successMsg = (String) session.getAttribute("successMsg");
							if (successMsg != null && !successMsg.isEmpty()) {
						%>
							<p class="text-center text-success fs-5"><%= successMsg %></p>
							<%
								session.removeAttribute("successMsg");
							%>
						<%
							}
						%>
						<!-- End Success Message -->

						<!-- Error Message -->
						<%
							String errorMsg = (String) session.getAttribute("errorMsg");
							if (errorMsg != null && !errorMsg.isEmpty()) {
						%>
							<p class="text-center text-danger fs-5"><%= errorMsg %></p>
							<%
								session.removeAttribute("errorMsg");
							%>
						<%
							}
						%>
						<!-- End Error Message -->

						<!-- Bootstrap Form -->
						<form action="adminLogin" method="post">
							<div class="mb-3">
								<label class="form-label">Email address</label>
								<input name="email" type="email" placeholder="Enter Email"
									class="form-control">
								<div id="emailHelp" class="form-text">We'll never share
									your email with anyone else.</div>
							</div>
							<div class="mb-3">
								<label class="form-label">Password</label>
								<input name="password" type="password" placeholder="Enter password"
									class="form-control">
							</div>

							<button type="submit"
								class="btn my-bg-color text-white col-md-12">Submit</button>
						</form>
						<!-- End Bootstrap Form -->
					</div>
				</div>
			</div>
		</div>
	</div>
	<!-- End Admin Login -->

</body>
</html>
