<%@page import="com.hms.entity.Doctor"%>
<%@page import="com.hms.dao.DoctorDAO"%>
<%@page import="com.hms.entity.User"%>
<%@page import="com.hms.entity.Appointment"%>
<%@page import="java.util.List"%>
<%@page import="com.hms.db.DBConnection"%>
<%@page import="com.hms.dao.AppointmentDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Appointment Page</title>

<!-- all css include -->
<%@include file="../component/allcss.jsp"%>

<!-- custom css for this page -->
<style type="text/css">
.my-card {
	box-shadow: 0px 0px 10px 1px maroon;
}

.my-bg-img {
	background: linear-gradient(rgba(0, 0, 0, .4), rgba(0, 0, 0, .4)), url("img/hospital1.jpg");
	height: 20vh;
	width: 100%;
	background-size: cover;
	background-repeat: no-repeat;
}
</style>
<!-- end of custom css for this page -->

</head>
<body>
	<%@include file="component/navbar.jsp"%>

	<%
		// Redirect to login if the user is not logged in
		User user = (User) session.getAttribute("userObj");
		if (user == null) {
			response.sendRedirect("user_login.jsp");
			return;
		}
	%>

	<!-- Start 1st Div -->
	<div class="container-fluid my-bg-img p-5">
		<p class="text-center fs-2 text-white"></p>
	</div>
	<!-- End of 1st Div -->

	<!-- Start 2nd Div -->
	<div class="container-fluid p-3">
		<p class="fs-2"></p>
		<div class="row">
			<!-- col-2 -->
			<div class="col-md-9">
				<div class="card my-card">
					<div class="card-body">
						<p class="fw-bold text-center myP-color fs-4">Appointment List</p>

						<%
							AppointmentDAO appDAO = new AppointmentDAO(DBConnection.getConn());
							DoctorDAO dDAO = new DoctorDAO(DBConnection.getConn());
							List<Appointment> list = appDAO.getAllAppointmentByLoginUser(user.getId());

							for (Appointment apptList : list) {
								Doctor doctor = dDAO.getDoctorById(apptList.getDoctorId());
						%>

						<table class="table table-striped">
							<thead>
								<tr class="my-bg-color text-white">
									<th scope="col">Full Name</th>
									<th scope="col">Gender</th>
									<th scope="col">Age</th>
									<th scope="col">Appointment Date</th>
									<th scope="col">Phone</th>
									<th scope="col">Diseases</th>
									<th scope="col">Doctor Name</th>
									<th scope="col">Status</th>
								</tr>
							</thead>
							<tbody>
								<tr>
									<td><%= apptList.getFullName() %></td>
									<td><%= apptList.getGender() %></td>
									<td><%= apptList.getAge() %></td>
									<td><%= apptList.getAppointmentDate() %></td>
									<td><%= apptList.getPhone() %></td>
									<td><%= apptList.getDiseases() %></td>
									<td><%= doctor.getFullName() %></td>
									<td>
										<%
											if ("Pending".equals(apptList.getStatus())) {
										%>
											<a href="" class="btn btn-sm btn-warning">Pending</a>
										<%
											} else {
												out.print(apptList.getStatus());
											}
										%>
									</td>
								</tr>
								<%
									} // End of for loop
								%>
							</tbody>
						</table>

					</div>
				</div>
			</div>

			<!-- col-1 -->
			<div class="col-md-3 p-3">
				<img alt="" src="img/wdoc.jpg" width="250" height="">
			</div>
		</div>
	</div>
	<!-- End 2nd Div -->

</body>
</html>
