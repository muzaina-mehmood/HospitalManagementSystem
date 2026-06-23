<%@ page contentType="text/html" pageEncoding="UTF-8"%>

<nav class="navbar navbar-expand-lg navbar-dark bg-primary">

    <div class="container-fluid">

        <a class="navbar-brand" href="dashboard.jsp">
            Hospital Management System
        </a>

        <button class="navbar-toggler"
                type="button"
                data-bs-toggle="collapse"
                data-bs-target="#navbarNav">

            <span class="navbar-toggler-icon"></span>

        </button>

        <div class="collapse navbar-collapse"
             id="navbarNav">

            <ul class="navbar-nav ms-auto">

                <li class="nav-item">
                    <a class="nav-link"
                       href="dashboard.jsp">
                        Dashboard
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link"
                       href="patient.jsp">
                        Patients
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link"
                       href="doctor.jsp">
                        Doctors
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link"
                       href="appointment.jsp">
                        Appointments
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link text-warning"
                       href="LogoutServlet">
                        Logout
                    </a>
                </li>

            </ul>

        </div>

    </div>

</nav>