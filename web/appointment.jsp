<%@page import="java.util.*"%>
<%@page import="model.Appointment"%>
<%@page import="dao.AppointmentDAO"%>

<%
AppointmentDAO dao = new AppointmentDAO();
List<Appointment> list = dao.getAllAppointments();

if(list == null){
    list = new ArrayList<>();
}
%>

<!DOCTYPE html>
<html>
<head>

<title>Appointment Management</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<link rel="stylesheet" href="assets/css/style.css">

</head>

<body>
    
<!-- TOP NAVBAR -->
<nav class="navbar navbar-expand-lg topbar">

<div class="container-fluid">

<a class="navbar-brand text-white fw-bold" href="#">
 Hospital Management System
</a>
    
</div>

</nav>

<div class="d-flex">

<!-- Sidebar -->
<div class="sidebar">

<h4 class="text-white text-center mb-4">HMS</h4>

<a href="dashboard.jsp"><i class="bi bi-speedometer2"></i> Dashboard</a>
<a href="patient.jsp"><i class="bi bi-people"></i> Patients</a>
<a href="doctor.jsp"><i class="bi bi-person-badge"></i> Doctors</a>
<a href="appointment.jsp"><i class="bi bi-calendar"></i> Appointments</a>

</div>

<!-- Main Content -->
<div class="container-fluid p-4">

<div class="card p-4">

<div class="d-flex justify-content-between align-items-center">

<h3>Appointment List</h3>


</div>

<hr>

<!-- BOOK APPOINTMENT FORM -->
<form action="AppointmentServlet" method="post" id="book">

<div class="row g-2">

<div class="col-md-3">
<input type="number" name="patientId" class="form-control" placeholder="Patient ID" required>
</div>

<div class="col-md-3">
<input type="number" name="doctorId" class="form-control" placeholder="Doctor ID" required>
</div>

<div class="col-md-3">
<input type="date" name="date" class="form-control" required>
</div>

<div class="col-md-2">
<select name="status" class="form-control">
<option>Pending</option>
<option>Completed</option>
<option>Cancelled</option>
</select>
</div>

<div class="col-md-1">
<button class="btn btn-primary w-100">Book</button>
</div>

</div>

</form>

<br>

<!-- SEARCH -->
<input type="text" id="search" class="form-control" placeholder="Search Appointment">

<br>

<!-- TABLE -->
<table class="table table-bordered table-hover">

<thead class="table-dark text-center">

<tr>
<th>ID</th>
<th>Patient</th>
<th>Doctor</th>
<th>Date</th>
<th>Status</th>
<th>Action</th>
</tr>

</thead>

<tbody id="tableBody">

<%
for(Appointment a : list){
%>

<tr class="text-center">

<td><%=a.getId()%></td>
<td><%=a.getPatientId()%></td>
<td><%=a.getDoctorId()%></td>
<td><%=a.getDate()%></td>

<td>

<%
String status = a.getStatus();

String badge = "bg-warning";

if(status != null){
    if(status.equalsIgnoreCase("Completed")){
        badge = "bg-success";
    } else if(status.equalsIgnoreCase("Cancelled")){
        badge = "bg-danger";
    }
}
%>

<span class="badge <%=badge%>">
<%=status%>
</span>

</td>

<td>

<a
href="viewAppointment.jsp?id=<%=a.getId()%>"
class="btn btn-success btn-sm">

View

</a>

<a
href="editAppointment.jsp?id=<%=a.getId()%>"
class="btn btn-primary btn-sm">

Edit

</a>

<a
href="DeleteAppointmentServlet?id=<%=a.getId()%>"
class="btn btn-danger btn-sm"

onclick=
"return confirm('Delete Appointment?')">

Delete

</a>

</td>

</tr>

<%
}
%>

</tbody>

</table>

</div>

</div>

</div>

<!-- ===================== FOOTER ===================== -->

<footer class="text-center mt-4 p-3 bg-dark text-white">

© 2026 Hospital Management System | Developed by You

</footer>

</div> <!-- main-content end -->

</div> <!-- d-flex end -->

<!-- SEARCH SCRIPT -->
<script>

document.getElementById("search").addEventListener("keyup", function () {

let value = this.value.toLowerCase();

let rows = document.querySelectorAll("#tableBody tr");

rows.forEach(r => {

r.style.display =
r.innerText.toLowerCase().includes(value)
? ""
: "none";

});

});

</script>

</body>
</html>