<%@ page import="service.HospitalService" %>
<%@ page import="java.util.*" %>
<%@ page import="model.Appointment" %>

<%
HospitalService service = new HospitalService();

int patients = service.getAllPatients().size();
int doctors = service.getAllDoctors().size();
int appointments = service.getAllAppointments().size();

List<Appointment> list = service.getAllAppointments();

/* ================= SEARCH FUNCTION ADDED ONLY ================= */
String search = request.getParameter("search");

if(search != null && !search.trim().isEmpty()) {

    search = search.toLowerCase();

    if(search.contains("patient")) {
        response.sendRedirect("patient.jsp");
        return;
    }
    else if(search.contains("doctor")) {
        response.sendRedirect("doctor.jsp");
        return;
    }
    else if(search.contains("Patient Records")) {
        response.sendRedirect("patient.js");
        return;
    }
}
%>

<!DOCTYPE html>
<html>
<head>

<title>Hospital Dashboard</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
<link rel="stylesheet" href="assets/css/style.css">
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

</head>

<body>

<!-- TOP NAVBAR -->
<nav class="navbar navbar-expand-lg topbar">

<div class="container-fluid">

<a class="navbar-brand text-white fw-bold" href="#">
 Hospital Management System
</a>

<!-- SEARCH BAR (ONLY NAME ADDED) -->
<form class="d-flex search-box" method="get">
<input class="form-control" 
       type="search" 
       name="search"
       placeholder="Search patients, doctors...">
</form>

<div class="d-flex align-items-center gap-3 text-white">

<i class="bi bi-bell fs-5"></i>

<div class="admin-box">
 Admin
</div>

</div>

</div>

</nav>

<div class="d-flex">

<!-- SIDEBAR -->
<div class="sidebar">

<h4 class="text-white text-center mb-4">HMS</h4>

<a href="dashboard.jsp"><i class="bi bi-speedometer2"></i> Dashboard</a>
<a href="patient.jsp"><i class="bi bi-people"></i> Patients</a>
<a href="doctor.jsp"><i class="bi bi-person-badge"></i> Doctors</a>
<a href="appointment.jsp"><i class="bi bi-calendar"></i> Appointments</a>
<a href="LogoutServlet"><i class="bi bi-box-arrow-right"></i> Logout</a>

</div>

<!-- MAIN CONTENT -->
<div class="main-content container-fluid">

<div class="mt-4 mb-3">
<h2 class="fw-bold">Dashboard Overview</h2>
<p class="text-muted">Hospital Management System Control Panel</p>
</div>

<div class="row g-3">

<div class="col-md-4">
<div class="dashboard-card card-blue">
<div class="card-body">
<h6>Total Patients</h6>
<h2><%=patients%></h2>
<i class="bi bi-people-fill icon"></i>
</div>
</div>
</div>

<div class="col-md-4">
<div class="dashboard-card card-green">
<div class="card-body">
<h6>Total Doctors</h6>
<h2><%=doctors%></h2>
<i class="bi bi-person-badge-fill icon"></i>
</div>
</div>
</div>

<div class="col-md-4">
<div class="dashboard-card card-orange">
<div class="card-body">
<h6>Appointments</h6>
<h2><%=appointments%></h2>
<i class="bi bi-calendar-check-fill icon"></i>
</div>
</div>
</div>

</div>

<div class="row mt-4">

<div class="col-md-7">
<div class="card p-3">
<h5>Patient Analytics</h5>
<canvas id="patientChart"></canvas>
</div>
</div>

<div class="col-md-5">
<div class="card p-3">
<h5>Doctor Distribution</h5>
<canvas id="doctorChart"></canvas>
</div>
</div>

</div>

<div class="card p-3 mt-4">

<h5>Appointments</h5>

<table class="table table-hover">

<thead>
<tr>
<th>ID</th>
<th>Patient</th>
<th>Doctor</th>
<th>Date</th>
<th>Status</th>
</tr>
</thead>

<tbody>

<%
for(Appointment a : list){
%>

<tr>
<td><%=a.getId()%></td>
<td><%=a.getPatientId()%></td>
<td><%=a.getDoctorId()%></td>
<td><%=a.getDate()%></td>
<td>
<span class="badge bg-success">
<%=a.getStatus()%>
</span>
</td>
</tr>

<% } %>

</tbody>

</table>

</div>

</div>
</div>

<footer class="text-center mt-4 p-3 bg-dark text-white">
© 2026 Hospital Management System | Developed by You
</footer>

<script>
new Chart(document.getElementById("patientChart"), {
type: "bar",
data: {
labels: ["Patients"],
datasets: [{
label: "Total Patients",
data: [<%=patients%>],
backgroundColor: 'rgba(122,166,255,0.2)'
}]
}
});

new Chart(document.getElementById("doctorChart"), {
type: "pie",
data: {
labels: ["Doctors", "Patients"],
datasets: [{
data: [<%=doctors%>, <%=patients%>],
backgroundColor: ['#a5d8ff', '#b2f2bb']
}]
}
});
</script>

</body>
</html>