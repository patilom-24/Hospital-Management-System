<%@page import="java.util.List"%>
<%@page import="com.hms.db.DBConnection"%>
<%@page import="com.hms.entity.Specialist"%>
<%@page import="com.hms.dao.SpecialistDAO"%>
<%@page import="com.hms.entity.Doctor"%>
<%@page import="com.hms.dao.DoctorDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Doctor | Doctor</title>
<%@include file="../component/allcss.jsp"%>

<!-- customs css for this page -->
<style type="text/css">
.my-card {
	box-shadow: 0px 0px 10px 1px maroon;
}
</style>
<!-- end of customs css for this page -->

</head>
<body>
	<%@include file="navbar.jsp"%>

	<%
		// Check if doctorObj1 is null and redirect if necessary
		Object doctorObj1 = session.getAttribute("doctorObj1");
		if (doctorObj1 == null) {
			response.sendRedirect("../doctor_login.jsp");
			return;
		}
	%>

	<div class="container p-4">
		<div class="row">
			<div class="col-md-4">
				<div class="card my-card">

					<div class="card-body">
						<p class="fs-3 text-center text-success">Change Password</p>

						<!-- for message -->
						<%
							String successMsg = (String) session.getAttribute("successMsg");
							String errorMsg = (String) session.getAttribute("errorMsg");

							if (successMsg != null && !successMsg.isEmpty()) {
						%>
						<p class="text-center text-success fs-5"><%= successMsg %></p>
						<%
								session.removeAttribute("successMsg");
							}
							if (errorMsg != null && !errorMsg.isEmpty()) {
						%>
						<p class="text-center text-danger fs-5"><%= errorMsg %></p>
						<%
								session.removeAttribute("errorMsg");
							}
						%>
						<!-- end of message -->

						<!-- doctor change password form -->

						<form action="../doctorChangePassword" method="post">
							<div class="mb-3">
								<label class="form-label">Enter New Password</label>
								<input name="newPassword" type="password" placeholder="Enter new password" class="form-control" required="required">
							</div>
							<div class="mb-3">
								<label class="form-label">Enter Old Password</label>
								<input name="oldPassword" type="password" placeholder="Enter old password" class="form-control" required>
							</div>
							<input type="hidden" value="<%= ((Doctor)doctorObj1).getId() %>" name="doctorId">
							<button type="submit" class="btn btn-success col-md-12">Change Password</button>
						</form>
						<!-- doctor change password form -->
					</div>
				</div>
			</div>

			<!-- doctor edit -->

			<div class="col-md-6 offset-md-2">
				<div class="card my-card">
					<div class="card-body">
						<p class="fs-3 text-center text-success">Edit Doctor Profile</p>

						<!-- for message -->
						<%
							String successMsgForD = (String) session.getAttribute("successMsgForD");
							String errorMsgForD = (String) session.getAttribute("errorMsgForD");

							if (successMsgForD != null && !successMsgForD.isEmpty()) {
						%>
						<p class="text-center text-success fs-5"><%= successMsgForD %></p>
						<%
								session.removeAttribute("successMsgForD");
							}
							if (errorMsgForD != null && !errorMsgForD.isEmpty()) {
						%>
						<p class="text-center text-danger fs-5"><%= errorMsgForD %></p>
						<%
								session.removeAttribute("errorMsgForD");
							}
						%>
						<!-- end of message -->

						<%
							SpecialistDAO spDAO = new SpecialistDAO(DBConnection.getConn());
							List<Specialist> spList = spDAO.getAllSpecialist();
						%>

						<!-- bootstrap form -->
						<form action="../doctorEditProfile" method="post">
							<div class="mb-3">
								<label class="form-label">Full Name</label>
								<input name="fullName" type="text" placeholder="Enter full name" class="form-control" value="<%= ((Doctor)doctorObj1).getFullName() %>">
							</div>
							<div class="mb-3">
								<label class="form-label">Date of Birth</label>
								<input name="dateOfBirth" type="date" placeholder="Enter DOB" class="form-control" value="<%= ((Doctor)doctorObj1).getDateOfBirth() %>">
							</div>
							<div class="mb-3">
								<label class="form-label">Qualification</label>
								<input name="qualification" type="text" placeholder="Enter qualification" class="form-control" value="<%= ((Doctor)doctorObj1).getQualification() %>">
							</div>

							<div class="mb-3">
								<label class="form-label">Specialist</label>
								<select class="form-control" name="specialist">
									<option><%= ((Doctor)doctorObj1).getSpecialist() %></option>
									<%
										for (Specialist sp : spList) {
									%>
									<option><%= sp.getSpecialistName() %></option>
									<%
										}
									%>
								</select>
							</div>

							<div class="mb-3">
								<label class="form-label">Email address</label>
								<input name="email" type="email" placeholder="Enter Email" class="form-control" readonly value="<%= ((Doctor)doctorObj1).getEmail() %>">
							</div>
							<div class="mb-3">
								<label class="form-label">Phone</label>
								<input name="phone" type="text" placeholder="Enter mobile number" class="form-control" value="<%= ((Doctor)doctorObj1).getPhone() %>">
							</div>
							
							<input type="hidden" value="<%= ((Doctor)doctorObj1).getId() %>" name="doctorId">

							<button type="submit" class="btn btn-success text-white col-md-12">Update</button>
						</form>
						<!-- end of bootstrap form -->
					</div>
				</div>
			</div>
			<!-- end of doctor edit -->
		</div>
	</div>
</body>
</html>
