<%@ page import="dao.PatientDAO" %>
<%@ page import="model.Patient" %>
<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html>
<head>

    <title>Patient Management</title>

    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <link rel="stylesheet" href="assets/css/style.css">

</head>

<body>

<nav class="navbar navbar-expand-lg topbar">
    <div class="container-fluid">
        <a class="navbar-brand text-white fw-bold" href="#">
            Hospital Management System
        </a>
    </div>
</nav>

<div class="d-flex">

    <div class="sidebar">
        <h4 class="text-white text-center mb-4">HMS</h4>

        <a href="dashboard.jsp">Dashboard</a>
        <a href="patient.jsp">Patients</a>
        <a href="doctor.jsp">Doctors</a>
        <a href="appointment.jsp">Appointments</a>
    </div>

    <div class="container-fluid p-4">

        <div class="row">

            <div class="col-md-4">

                <div class="card p-4 shadow-sm">

                    <h4 class="mb-3">Add Patient</h4>

                    <form action="PatientServlet" method="post">

                        <input type="text" name="name" class="form-control mb-2" placeholder="Patient Name" required>

                        <input type="number" name="age" class="form-control mb-2" placeholder="Age" required>

                        <select name="gender" class="form-control mb-2" required>
                            <option value="">Select Gender</option>
                            <option>Male</option>
                            <option>Female</option>
                        </select>

                        <input type="text" name="disease" class="form-control mb-2" placeholder="Disease" required>

                        <button class="btn btn-primary w-100">+ Add Patient</button>

                    </form>

                </div>
            </div>

            <div class="col-md-8">

                <div class="card shadow-sm border-0">

                    <div class="card-header bg-white">
                        <h5 class="mb-0 fw-bold">Patient Records</h5>
                    </div>

                    <div class="card-body p-0">

                        <table class="table table-hover mb-0">

                            <thead class="bg-light">
                                <tr>
                                    <th>Date</th>
                                    <th>Patient</th>
                                    <th>Age</th>
                                    <th>Gender</th>
                                    <th>Disease</th>
                                    <th>Status</th>
                                </tr>
                            </thead>

                            <tbody>

                            <%
                                PatientDAO dao = new PatientDAO();
                                List<Patient> list = dao.getAllPatients();

                                if(list == null || list.isEmpty()){
                            %>

                                <tr>
                                    <td colspan="6" class="text-center p-4 text-muted">
                                        No Patients Found
                                    </td>
                                </tr>

                            <%
                                } else {
                                    for(Patient p : list){

                                        String status = p.getStatus();
                                        if(status == null) status = "Active";
                            %>

                                <tr>
                                    <td><%= new java.text.SimpleDateFormat("dd MMM yyyy").format(new java.util.Date()) %></td>
                                    <td><strong><%= p.getName() %></strong></td>
                                    <td><%= p.getAge() %></td>
                                    <td><%= p.getGender() %></td>
                                    <td><%= p.getDisease() %></td>
                                    <td>

                                        <% if(status.equals("Active")) { %>

                                            <span class="badge bg-success">Active</span>

                                            <a href="PatientStatusServlet?id=<%=p.getId()%>&status=Inactive"
                                               class="btn btn-sm btn-warning ms-2">
                                                Deactivate
                                            </a>

                                        <% } else { %>

                                            <span class="badge bg-danger">Inactive</span>

                                            <a href="PatientStatusServlet?id=<%=p.getId()%>&status=Active"
                                               class="btn btn-sm btn-success ms-2">
                                                Activate
                                            </a>

                                        <% } %>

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

    </div>

</div>
                            <!-- ===================== FOOTER ===================== -->

<footer class="text-center mt-4 p-3 bg-dark text-white">

© 2026 Hospital Management System | Developed by You

</footer>

</div> <!-- main-content end -->

</div> <!-- d-flex end -->

</body>
</html>