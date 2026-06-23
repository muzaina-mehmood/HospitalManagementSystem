<%@page import="dao.AppointmentDAO"%>
<%@page import="model.Appointment"%>

<%

int id =
Integer.parseInt(
request.getParameter("id")
);

AppointmentDAO dao =
new AppointmentDAO();

Appointment a =
dao.getAppointmentById(id);

%>

<!DOCTYPE html>

<html>

<head>

<title>
View Appointment
</title>

<link
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<link
rel="stylesheet"
href="assets/css/style.css">

</head>

<body>

<div class="container mt-5">

<div class="card p-4">

<h2 class="mb-4">

Appointment Details

</h2>

<hr>

<div class="row">

<div class="col-md-6">

<h6>ID</h6>

<p>
<%=a.getId()%>
</p>

</div>


<div class="col-md-6">

<h6>Patient ID</h6>

<p>
<%=a.getPatientId()%>
</p>

</div>

</div>


<div class="row">

<div class="col-md-6">

<h6>Doctor ID</h6>

<p>
<%=a.getDoctorId()%>
</p>

</div>


<div class="col-md-6">

<h6>Date</h6>

<p>
<%=a.getDate()%>
</p>

</div>

</div>


<div class="mt-3">

<h6>Status</h6>

<span class="badge bg-success">

<%=a.getStatus()%>

</span>

</div>


<br>

<a
href="appointment.jsp"
class="btn btn-primary">

Back

</a>

</div>

</div>

</body>

</html>