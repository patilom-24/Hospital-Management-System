<%@page import="com.hms.entity.Appointment"%>
<%@page import="java.util.List"%>
<%@page import="com.hms.entity.Doctor"%>
<%@page import="com.hms.dao.AppointmentDAO"%>
<%@page import="com.hms.db.DBConnection"%>
<%@page import="com.hms.dao.DoctorDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Patient Page</title>

<%@include file="../component/allcss.jsp"%>

<!-- customs css for this page -->
<style type="text/css">
.my-card {
	box-shadow: 0px 0px 10px 1px maroon;
	/*box-shadow: 0px 0px 10px 0px rgba(0,0,0,0.3);*/
}
</style>
<!-- end of customs css for this page -->

</head>
<body>
	<%@include file="navbar.jsp"%>

	<%
		// Check if doctorObj is in the session, redirect if not present
		Doctor doctor = (Doctor) session.getAttribute("doctorObj");
		if (doctor == null) {
			response.sendRedirect("../doctor_login.jsp");
			return;
		}
		
		// Retrieve messages from the session
		String successMsg = (String) session.getAttribute("successMsg");
		String errorMsg = (String) session.getAttribute("errorMsg");
		session.removeAttribute("successMsg");
		session.removeAttribute("errorMsg");

		// Retrieve appointments
		AppointmentDAO appDAO = new AppointmentDAO(DBConnection.getConn());
		List<Appointment> list = appDAO.getAllAppointmentByLoginDoctor(doctor.getId());
	%>

	<div class="container p-3">
		<div class="row">
			<div class="col-md-12">
				<div class="card my-card">
					<div class="card-body">
						<p class="text-center text-success fs-3">Patient Details</p>

						<!-- message print -->
						<!-- for success msg -->
						<%
							if (successMsg != null) {
						%>
							<p class="text-center text-success fs-5"><%= successMsg %></p>
						<%
							}
						%>

						<!-- for error msg -->
						<%
							if (errorMsg != null) {
						%>
							<p class="text-center text-danger fs-5"><%= errorMsg %></p>
						<%
							}
						%>
						<!-- End of message print -->

						<!-- table for patient list -->
						<table class="table table-striped">
							<thead>
								<tr>
									<th scope="col" style="padding-right: 100px">Full Name</th>
									<th scope="col">Gender</th>
									<th scope="col">Age</th>
									<th scope="col">Appointment Date</th>
									<th scope="col">Email</th>
									<th scope="col">Phone</th>
									<th scope="col">Diseases</th>
									<th scope="col">Status</th>
									<th scope="col">Action</th>
								</tr>
							</thead>
							<tbody>
								<%
									for (Appointment applist : list) {
								%>
								<tr>
									<th><%= applist.getFullName() %></th>
									<td><%= applist.getGender() %></td>
									<td><%= applist.getAge() %></td>
									<td><%= applist.getAppointmentDate() %></td>
									<td><%= applist.getEmail() %></td>
									<td><%= applist.getPhone() %></td>
									<td><%= applist.getDiseases() %></td>
									<td><%= applist.getStatus() %></td>
									<td>
										<%
											if ("Pending".equals(applist.getStatus())) {
										%>
										<a href="comment.jsp?id=<%= applist.getId() %>" class="btn btn-success btn-sm">Comment / Prescription</a>
										<%
											} else {
										%>
										<a href="#!" class="btn btn-success btn-sm disabled"><i class="fa fa-comment"></i> Comment / Prescription</a>
										<%
											}
										%>
									</td>
								</tr>
								<%
									}
								%>
							</tbody>
						</table>
						<!-- end table for doctor list -->

					</div>
				</div>
			</div>
		</div>
	</div>

</body>
</html>
