package controller;

import model.Doctor;
import service.HospitalService;

import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class DoctorServlet extends HttpServlet {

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

        String name =
                request.getParameter("name");

        String specialization =
                request.getParameter("specialization");

        Doctor doctor =
                new Doctor();

        doctor.setName(name);
        doctor.setSpecialization(
                specialization);

        service.addDoctor(doctor);

        response.sendRedirect("doctor.jsp");
    }
}