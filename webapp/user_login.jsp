<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Login</title>
<%@include file="component/allcss.jsp"%>

<!-- Custom CSS for this page -->
<style type="text/css">
.my-card {
	box-shadow: 0px 0px 10px 1px maroon;
}
</style>
<!-- End of custom CSS for this page -->

</head>
<body>
	<!-- Navbar -->
	<%@include file="component/navbar.jsp"%>
	<!-- End Navbar -->

	<!-- User Login -->
	<div class="container p-5">
		<div class="row">
			<div class="col-md-4 offset-md-4">
				<div class="card my-card">
					<div class="card-header text-center text-white my-bg-color">
						<p class="fs-4 text-center text-white mt-2">
							<i class="fa fa-group"></i> User Login
						</p>
					</div>
					
					<div class="card-body">
						<!-- Message handling -->
						<%
							String successMsg = (String) session.getAttribute("successMsg");
							String errorMsg = (String) session.getAttribute("errorMsg");

							if (successMsg != null) {
						%>
							<p class="text-center text-success fs-5"><%= successMsg %></p>
						<%
								session.removeAttribute("successMsg");
							}

							if (errorMsg != null) {
						%>
							<p class="text-center text-danger fs-5"><%= errorMsg %></p>
						<%
								session.removeAttribute("errorMsg");
							}
						%>
						<!-- End of message handling -->

						<!-- Bootstrap form -->
						<form action="userLogin" method="post">
							<div class="mb-3">
								<label class="form-label">Email address</label>
								<input name="email" type="email" placeholder="Enter Email" class="form-control">
								<div id="emailHelp" class="form-text">We'll never share your email with anyone else.</div>
							</div>
							<div class="mb-3">
								<label class="form-label">Password</label>
								<input name="password" type="password" placeholder="Enter password" class="form-control">
							</div>

							<button type="submit" class="btn col-md-12 text-white my-bg-color">Submit</button>
						</form>
						<br>Don't have an account? <a href="signup.jsp" class="text-decoration-none">Create one</a>
						<!-- End of Bootstrap form -->
					</div>
				</div>
			</div>
		</div>
	</div>
	<!-- End of User Login -->

</body>
</html>
