package controller;

import model.Patient;
import service.HospitalService;

import java.io.IOException;

import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class PatientServlet extends HttpServlet {

    private HospitalService service;

    @Override
    public void init() {
        service = new HospitalService();
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {

            // ================= PATIENT =================
            String name = request.getParameter("name");
            String ageStr = request.getParameter("age");
            String gender = request.getParameter("gender");
            String disease = request.getParameter("disease");

            int age = (ageStr != null && !ageStr.isEmpty())
                    ? Integer.parseInt(ageStr)
                    : 0;

            Patient patient = new Patient();
            patient.setName(name);
            patient.setAge(age);
            patient.setGender(gender);
            patient.setDisease(disease);

            boolean result = service.addPatient(patient);

            // ================= REDIRECT =================
            if (result) {
                response.sendRedirect("patient.jsp?success=1");
            } else {
                response.sendRedirect("patient.jsp?error=1");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("patient.jsp?error=exception");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect("patient.jsp");
    }
}