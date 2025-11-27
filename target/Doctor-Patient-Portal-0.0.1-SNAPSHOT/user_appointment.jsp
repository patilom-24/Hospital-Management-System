<%@page import="com.hms.entity.Doctor"%>
<%@page import="com.hms.dao.UserDAO"%>
<%@page import="java.util.List"%>
<%@page import="com.hms.db.DBConnection"%>
<%@page import="com.hms.dao.DoctorDAO"%>
<%@page import="java.sql.*, com.hms.dao.AppointmentDAO, com.hms.entity.Appointment"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@page isELIgnored="false"%>

<%
if ("post".equalsIgnoreCase(request.getMethod())) {
    try {
        String email = request.getParameter("email");
        Connection conn = DBConnection.getConn();
        UserDAO userDAO = new UserDAO(conn);

        // Fetch userId from email
        int userId = userDAO.getUserIdByEmail(email);

        // If userId is not found, return error message
        if (userId == -1) {
%>
            <script>
                alert("Email not found. Please register first.");
                window.location.href = "user_appointment.jsp";
            </script>
<%
            return;
        }

        String fullName = request.getParameter("fullName");
        String gender = request.getParameter("gender");
        String age = request.getParameter("age");
        String appointmentDate = request.getParameter("appointmentDate");
        String phone = request.getParameter("phone");
        String diseases = request.getParameter("diseases");
        String address = request.getParameter("address");
        String status = "Pending";

        // Validate doctorId
        int doctorId;
        try {
            doctorId = Integer.parseInt(request.getParameter("doctorNameSelect"));
        } catch (NumberFormatException e) {
%>
            <script>
                alert("Invalid doctor selection.");
                window.location.href = "user_appointment.jsp";
            </script>
<%
            return;
        }

        // Create appointment object
        Appointment appointment = new Appointment(userId, fullName, gender, age, appointmentDate, email, phone, diseases, doctorId, address, status);

        // Save appointment to DB
        AppointmentDAO appointmentDAO = new AppointmentDAO(conn);
        
        if (appointmentDAO.addAppointment(appointment)) {
%>
            <script>
                alert("Appointment booked successfully!");
                window.location.href = "user_appointment.jsp";
            </script>
<%
        } else {
%>
            <script>
                alert("Failed to book appointment!");
                window.location.href = "user_appointment.jsp";
            </script>
<%
        }
    } catch (Exception e) {
%>
        <script>
            alert("Invalid input: <%= e.getMessage() %>");
            window.location.href = "user_appointment.jsp";
        </script>
<%
    }
}
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Appointment Page</title>
    <%@include file="../component/allcss.jsp"%>
    <style>
        .my-card { box-shadow: 0px 0px 10px 1px maroon; }
        .my-bg-img {
            background: linear-gradient(rgba(0, 0, 0, .4), rgba(0, 0, 0, .4)), url("img/hospital1.jpg");
            height: 20vh;
            width: 100%;
            background-size: cover;
            background-repeat: no-repeat;
        }
    </style>
</head>
<body>
    <%@include file="component/navbar.jsp"%>
    <div class="container-fluid my-bg-img p-5"></div>
    <div class="container p-3">
        <div class="row">
            <div class="col-md-6 p-5">
                <img alt="" src="img/doc3.jpg" width="370">
            </div>
            <div class="col-md-6">
                <div class="card my-card">
                    <div class="card-body">
                        <p class="text-center fs-3">User Appointment</p>
                        <form class="row g-3" method="post">
                            <div class="col-md-6">
                                <label class="form-label">Full Name</label>
                                <input required name="fullName" type="text" placeholder="Enter full name" class="form-control">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Gender</label>
                                <select class="form-control" name="gender" required>
                                    <option selected disabled>---Select Gender---</option>
                                    <option value="male">Male</option>
                                    <option value="female">Female</option>
                                    <option value="other">Other</option>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Age</label>
                                <input name="age" required type="number" placeholder="Enter your Age" class="form-control">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Appointment Date</label>
                                <input required name="appointmentDate" type="date" class="form-control">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Email</label>
                                <input name="email" required type="email" placeholder="Enter email" class="form-control">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Phone</label>
                                <input name="phone" required type="text" placeholder="Enter Mobile no." class="form-control">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Diseases</label>
                                <input required name="diseases" type="text" placeholder="Enter diseases" class="form-control">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Doctor</label>
                                <select required class="form-control" name="doctorNameSelect">
                                    <option selected disabled>---Select---</option>
                                    <%
                                        DoctorDAO doctorDAO = new DoctorDAO(DBConnection.getConn());
                                        List<Doctor> listOfDoctor = doctorDAO.getAllDoctor();
                                        for (Doctor d : listOfDoctor) {
                                    %>
                                    <option value="<%= d.getId() %>"><%= d.getFullName() %> (<%= d.getSpecialist() %>)</option>
                                    <%
                                        }
                                    %>
                                </select>
                            </div>
                            <div class="col-md-12">
                                <label class="form-label">Full Address</label>
                                <textarea name="address" required class="form-control" rows="3"></textarea>
                            </div>
                            <div class="col-md-12">
                                <button type="submit" class="btn my-bg-color text-white col-md-12">Submit</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <%@include file="component/footer.jsp" %>
</body>
</html>
