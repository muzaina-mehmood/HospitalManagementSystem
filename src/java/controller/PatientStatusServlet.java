package controller;

import dao.PatientDAO;
import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class PatientStatusServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String status = request.getParameter("status");

        PatientDAO dao = new PatientDAO();

        dao.updateStatus(id, status);

        response.sendRedirect("patient.jsp");
    }
}