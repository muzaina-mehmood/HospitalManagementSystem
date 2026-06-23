package controller;

import model.Appointment;
import service.HospitalService;

import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class AppointmentServlet extends HttpServlet {

    private HospitalService service;

    @Override
    public void init() {
        service = new HospitalService();
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int patientId =
                Integer.parseInt(
                request.getParameter("patientId"));

        int doctorId =
                Integer.parseInt(
                request.getParameter("doctorId"));

        String date =
                request.getParameter("date");

        String status =
                request.getParameter("status");

        Appointment appointment =
                new Appointment();

        appointment.setPatientId(patientId);
        appointment.setDoctorId(doctorId);
        appointment.setDate(date);
        appointment.setStatus(status);

        service.addAppointment(appointment);

        response.sendRedirect("appointment.jsp");
    }
}