package service;

import dao.*;
import model.*;
import java.util.List;

public class HospitalService {

    private PatientDAO patientDAO = new PatientDAO();
    private DoctorDAO doctorDAO = new DoctorDAO();
    private AppointmentDAO appointmentDAO = new AppointmentDAO();
    private UserDAO userDAO = new UserDAO();

    // ================= LOGIN =================
    public User login(String username, String password) {
        return userDAO.login(username, password);
    }

    // ================= PATIENT =================
    public boolean addPatient(Patient p) {
        return patientDAO.addPatient(p); // IMPORTANT: returns ID
    }

    public List<Patient> getAllPatients() {
        return patientDAO.getAllPatients();
    }

    public boolean deletePatient(int id) {
        return patientDAO.deletePatient(id);
    }

    // ================= DOCTOR =================
    public boolean addDoctor(Doctor d) {
        return doctorDAO.addDoctor(d);
    }

    public List<Doctor> getAllDoctors() {
        return doctorDAO.getAllDoctors();
    }

    public boolean deleteDoctor(int id) {
        return doctorDAO.deleteDoctor(id);
    }

    // ================= APPOINTMENT =================
    public boolean addAppointment(Appointment a) {
        return appointmentDAO.addAppointment(a);
    }

    public List<Appointment> getAllAppointments() {
        return appointmentDAO.getAllAppointments();
    }

    public boolean updateAppointmentStatus(int id, String status) {
        return appointmentDAO.updateStatus(id, status);
    }

    public boolean deleteAppointment(int id) {
        return appointmentDAO.deleteAppointment(id);
    }
    
    public boolean updateDoctor(Doctor d) {
        return doctorDAO.updateDoctor(d);
    }
}