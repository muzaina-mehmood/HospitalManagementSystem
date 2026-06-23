package controller;

import service.HospitalService;
import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class DeleteDoctorServlet extends HttpServlet {

    private HospitalService service;

    @Override
    public void init() {
        service = new HospitalService();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        int id =
            Integer.parseInt(request.getParameter("id"));

        service.deleteDoctor(id);

        response.sendRedirect("doctor.jsp");
    }
}