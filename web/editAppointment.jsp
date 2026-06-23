<%@page import="dao.AppointmentDAO"%>
<%@page import="model.Appointment"%>

<%

int id =
Integer.parseInt(request.getParameter("id"));

AppointmentDAO dao =
new AppointmentDAO();

Appointment a =
dao.getAppointmentById(id);

%>

<!DOCTYPE html>
<html>

<head>

<title>Edit Appointment</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<link rel="stylesheet" href="assets/css/style.css">

</head>

<body>

<div class="d-flex">

<!-- MAIN -->
<div class="container mt-4 p-4">

<div class="card p-4">

<h3>Edit Appointment</h3>

<hr>

<form action="UpdateAppointmentServlet" method="post">

<input type="hidden" name="id" value="<%=a.getId()%>">

<div class="mb-3">
<label>Patient ID</label>
<input type="number" class="form-control"
name="patientId"
value="<%=a.getPatientId()%>">
</div>

<div class="mb-3">
<label>Doctor ID</label>
<input type="number" class="form-control"
name="doctorId"
value="<%=a.getDoctorId()%>">
</div>

<div class="mb-3">
<label>Date</label>
<input type="date" class="form-control"
name="date"
value="<%=a.getDate()%>">
</div>

<div class="mb-3">
<label>Status</label>

<select name="status" class="form-control">

<option>Pending</option>
<option>Completed</option>
<option>Cancelled</option>

</select>

</div>

<button class="btn btn-success">
Update
</button>

<a href="appointment.jsp" class="btn btn-primary">
Back
</a>

</form>

</div>

</div>

</div>

</body>
</html>