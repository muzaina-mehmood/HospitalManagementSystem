package controller;

import dao.AppointmentDAO;
import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class DeleteAppointmentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        AppointmentDAO dao = new AppointmentDAO();
        dao.deleteAppointment(id);

        response.sendRedirect("appointment.jsp");
    }
}