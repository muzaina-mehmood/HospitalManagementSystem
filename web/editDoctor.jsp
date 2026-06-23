<%@page import="dao.DoctorDAO"%>
<%@page import="model.Doctor"%>
<%@page import="java.util.*"%>

<%
    int id = Integer.parseInt(request.getParameter("id"));

    DoctorDAO dao = new DoctorDAO();

    Doctor doctor = null;

    List<Doctor> doctors = dao.getAllDoctors();

    for(Doctor d : doctors){
        if(d.getId() == id){
            doctor = d;
            break;
        }
    }
%>

<!DOCTYPE html>
<html>
<head>

<title>Edit Doctor</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="assets/css/style.css">

</head>

<body>


<!-- MAIN CONTENT -->
<div class="main-content container-mt-5">

<div class="card p-4">
    
<h2 class=>Edit Doctor</h2>

<form action="UpdateDoctorServlet" method="post">

<input type="hidden" name="id" value="<%=doctor.getId()%>">

<div class="mb-3">
<label>Name</label>
<input type="text" name="name" class="form-control"
value="<%=doctor.getName()%>" required>
</div>

<div class="mb-3">
<label>Specialization</label>
<input type="text" name="specialization" class="form-control"
value="<%=doctor.getSpecialization()%>" required>
</div>

<button class="btn btn-success">Update Doctor</button>

<a href="doctor.jsp" class="btn btn-primary">Back</a>

</form>

</div>

</div>
</div>

</body>
</html>