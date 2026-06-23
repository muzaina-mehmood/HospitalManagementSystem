package controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

import model.Doctor;
import service.HospitalService;

public class UpdateDoctorServlet extends HttpServlet {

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

        int id =
            Integer.parseInt(request.getParameter("id"));

        String name =
            request.getParameter("name");

        String specialization =
            request.getParameter("specialization");

        Doctor doctor = new Doctor();

        doctor.setId(id);
        doctor.setName(name);
        doctor.setSpecialization(specialization);

        service.updateDoctor(doctor);

        response.sendRedirect("doctor.jsp");
    }
}