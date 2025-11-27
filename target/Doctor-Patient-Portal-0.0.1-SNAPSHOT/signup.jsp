<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Signup Page</title>
<!-- Bootstrap CSS -->
<%@include file="component/allcss.jsp"%>
<!-- End of Bootstrap CSS -->

<!-- Custom CSS for this page -->
<style type="text/css">
.my-card {
	box-shadow: 0px 0px 10px 1px maroon;
}
</style>
<!-- End of Custom CSS for this page -->

</head>
<body>
	<!-- Navbar -->
	<%@include file="component/navbar.jsp"%>
	<!-- End Navbar -->

	<!-- User Register -->
	<div class="container p-5">
		<div class="row">
			<div class="col-md-4 offset-md-4">
				<div class="card my-card">
					<div class="card-header text-center text-white my-bg-color">
						<p class="fs-4 text-center text-white mt-2">
							<i class="fa fa-user-plus"></i> User Register
						</p>
					</div>
					<div class="card-body">
						<!-- Message print -->
						<%
							String successMsg = (String) session.getAttribute("successMsg");
							String errorMsg = (String) session.getAttribute("errorMsg");
							if (successMsg != null) {
						%>
								<p class="text-center text-success fs-3"><%= successMsg %></p>
						<%
								session.removeAttribute("successMsg");
							}
							if (errorMsg != null) {
						%>
								<p class="text-center text-danger fs-3"><%= errorMsg %></p>
						<%
								session.removeAttribute("errorMsg");
							}
						%>
						<!-- End of message print -->

						<!-- Bootstrap form -->
						<form action="user_register" method="post">
							<div class="mb-3">
								<label class="form-label">Full Name</label>
								<input name="fullName" type="text" placeholder="Enter full name"
									class="form-control">
							</div>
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

							<button type="submit" class="btn my-bg-color text-white col-md-12">Register</button>
						</form>
						<!-- End of Bootstrap form -->
					</div>
				</div>
			</div>
		</div>
	</div>
	<!-- End of User Register -->

</body>
</html>
