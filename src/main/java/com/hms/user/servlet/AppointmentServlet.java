package com.hms.user.servlet;

import java.io.IOException;
import java.sql.Date;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.hms.dao.AppointmentDAO;
import com.hms.db.DBConnection;
import com.hms.entity.Appointment;


public class AppointmentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Read form data
            int userId = Integer.parseInt(request.getParameter("userId"));
            String fullName = request.getParameter("fullName");
            String gender = request.getParameter("gender");
            String age = request.getParameter("age") ;
            String appointmentDate = request.getParameter("appointmentDate");
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");
            String diseases = request.getParameter("diseases");
            int doctorId = Integer.parseInt(request.getParameter("doctorId"));
            String address = request.getParameter("address");

            // Create appointment object (status defaults to "Pending")
            Appointment appointment = new Appointment(userId, fullName, gender, String.valueOf(age),
                    appointmentDate.toString(), email, phone, diseases, doctorId, address, "Pending");
            System.out.println(appointment);

            // Save appointment using DAO
            AppointmentDAO appointmentDAO = new AppointmentDAO(DBConnection.getConn());
            boolean success = appointmentDAO.addAppointment(appointment);

            if (success) {
                response.sendRedirect("user_appointment.jsp");
            } else {
                response.sendRedirect("user_appointment.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("appointment-error.jsp");
        }
    }
}
