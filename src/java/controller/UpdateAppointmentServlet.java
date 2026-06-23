package controller;

import dao.AppointmentDAO;
import model.Appointment;

import java.io.IOException;

import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class UpdateAppointmentServlet
extends HttpServlet{

@Override
protected void doPost(

HttpServletRequest request,
HttpServletResponse response

)

throws ServletException,
IOException{

Appointment a=
new Appointment();

a.setId(
Integer.parseInt(
request.getParameter("id")
));

a.setPatientId(
Integer.parseInt(
request.getParameter("patientId")
));

a.setDoctorId(
Integer.parseInt(
request.getParameter("doctorId")
));

a.setDate(
request.getParameter("date")
);

a.setStatus(
request.getParameter("status")
);

AppointmentDAO dao=
new AppointmentDAO();

dao.updateAppointment(a);

response.sendRedirect(
"appointment.jsp"
);

}

}