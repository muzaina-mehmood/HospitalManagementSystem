<%@page import="java.util.*"%>
<%@page import="model.Doctor"%>
<%@page import="dao.DoctorDAO"%>

<%
    DoctorDAO dao = new DoctorDAO();
    List<Doctor> doctors = dao.getAllDoctors();

    String search = request.getParameter("search");
    if(search == null){
        search = "";
    }
%>

<!DOCTYPE html>
<html>
<head>

<title>Doctor Management</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="assets/css/style.css">

</head>

<body>

<!-- ================= TOP NAVBAR ================= -->
<nav class="navbar navbar-expand-lg topbar">

<div class="container-fluid">

<a class="navbar-brand text-white fw-bold" href="dashboard.jsp">
Hospital Management System
</a>

</div>
</nav>

<!-- ================= MAIN LAYOUT ================= -->
<div class="d-flex">

    <!-- ================= SIDEBAR ================= -->
    <div class="sidebar">

        <h4>HMS</h4>

        <a href="dashboard.jsp"><i class="bi bi-speedometer2"></i> Dashboard</a>
        <a href="patient.jsp"><i class="bi bi-people"></i> Patients</a>
        <a href="doctor.jsp"><i class="bi bi-person-badge"></i> Doctors</a>
        <a href="appointment.jsp"><i class="bi bi-calendar"></i> Appointments</a>

    </div>

    <!-- ================= MAIN CONTENT ================= -->
    <div class="main-content">

        <h2 class="fw-bold mb-4">Doctor Management</h2>

        <!-- ADD DOCTOR -->
        <div class="card p-4 mb-4">

            <h5 class="mb-3">Add Doctor</h5>

            <form action="DoctorServlet" method="post">

                <div class="row">

                    <div class="col-md-6 mb-3">
                        <label>Name</label>
                        <input type="text" name="name" class="form-control" required>
                    </div>

                    <div class="col-md-6 mb-3">
                        <label>Specialization</label>
                        <input type="text" name="specialization" class="form-control" required>
                    </div>

                </div>

                <button class="btn btn-primary">
                    Save Doctor
                </button>

            </form>

        </div>

        <!-- DOCTOR TABLE -->
        <div class="card p-4">

            <h5 class="mb-3">Doctor List</h5>

            <div class="table-responsive">

                <table class="table table-hover">

                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Specialization</th>
                            <th>Action</th>
                        </tr>
                    </thead>

                    <tbody>

                    <%
                    for(Doctor d : doctors){

                        if(search.equals("") ||
                           d.getName().toLowerCase().contains(search.toLowerCase())){
                    %>

                        <tr>
                            <td><%=d.getId()%></td>
                            <td><%=d.getName()%></td>
                            <td><%=d.getSpecialization()%></td>

                            <td>

                                <a href="editDoctor.jsp?id=<%=d.getId()%>"
                                   class="btn btn-warning btn-sm">
                                    Edit
                                </a>

                                <a href="DeleteDoctorServlet?id=<%=d.getId()%>"
                                   class="btn btn-danger btn-sm"
                                   onclick="return confirm('Delete Doctor?')">
                                    Delete
                                </a>

                            </td>
                        </tr>

                    <%
                        }
                    }
                    %>

                    </tbody>

                </table>

            </div>

        </div>
                    
    </div>

</div>
                    <footer class="text-center mt-4 p-3 bg-dark text-white">
                        © 2026 Hospital Management System | Developed by You
                    </footer>

</body>
</html>