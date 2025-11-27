<%@page import="com.hms.entity.Doctor"%>
<%@page import="com.hms.db.DBConnection"%>
<%@page import="com.hms.dao.DoctorDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Index Page | Doctor</title>
<%@include file="../component/allcss.jsp"%>

<!-- customs css for this page -->
<style type="text/css">
.my-card {
	box-shadow: 0px 0px 10px 1px maroon;
}
</style>
</head>
<body>
	<%@include file="navbar.jsp"%>

	<%
		// Check if doctorObj is null and redirect if necessary
		Doctor currentLoginDoctor = (Doctor) session.getAttribute("doctorObj");
		if (currentLoginDoctor == null) {
			response.sendRedirect("../doctor_login.jsp");
			return;
		}

		DoctorDAO docDAO = new DoctorDAO(DBConnection.getConn());
		int totalNumberOfDoctor = docDAO.countTotalDoctor();
		int totalAppointments = docDAO.countTotalAppointmentByDoctorId(currentLoginDoctor.getId());
	%>

	<div class="container p-5">
		<p class="text-center text-success fs-3">Doctor DashBoard</p>

		<div class="row">
			<div class="col-md-4 offset-md-2">
				<div class="card my-card">
					<div class="card-body text-center text-success">
						<i class="fa-solid fa-user-doctor fa-3x"></i><br>
						<p class="fs-4 text-center">
							Doctor <br><%= totalNumberOfDoctor %>
						</p>
					</div>
				</div>
			</div>

			<div class="col-md-4">
				<div class="card my-card">
					<div class="card-body text-center text-success">
						<i class="fa-solid fa-calendar-check fa-3x"></i><br>
						<p class="fs-4 text-center">
							Total Appointment <br> <%= totalAppointments %>
						</p>
					</div>
				</div>
			</div>
		</div>
	</div>

</body>
</html>
