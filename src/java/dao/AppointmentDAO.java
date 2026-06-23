package dao;

import model.Appointment;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class AppointmentDAO {

    public boolean addAppointment(Appointment a) {

        try {

            Connection con =
                    DBConnection.getConnection();

            String sql =
            "INSERT INTO appointment(patient_id,doctor_id,date,status) VALUES(?,?,?,?)";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setInt(1, a.getPatientId());
            ps.setInt(2, a.getDoctorId());
            ps.setString(3, a.getDate());
            ps.setString(4, a.getStatus());

            return ps.executeUpdate() > 0;

        }

        catch(Exception e){
            e.printStackTrace();
        }

        return false;
    }



    public List<Appointment> getAllAppointments(){

        List<Appointment> list =
                new ArrayList<>();

        try{

            Connection con =
                    DBConnection.getConnection();

            Statement st =
                    con.createStatement();

            ResultSet rs =
                    st.executeQuery(
                    "SELECT * FROM appointment"
                    );

            while(rs.next()){

                Appointment a =
                        new Appointment();

                a.setId(
                        rs.getInt("id")
                );

                a.setPatientId(
                        rs.getInt("patient_id")
                );

                a.setDoctorId(
                        rs.getInt("doctor_id")
                );

                a.setDate(
                        rs.getString("date")
                );

                a.setStatus(
                        rs.getString("status")
                );

                list.add(a);

            }

        }

        catch(Exception e){

            e.printStackTrace();

        }

        return list;

    }



    public Appointment getAppointmentById(
            int id
    ){

        Appointment a=null;

        try{

            Connection con=
                    DBConnection.getConnection();

            PreparedStatement ps=
                    con.prepareStatement(

                    "SELECT * FROM appointment WHERE id=?"

                    );

            ps.setInt(1,id);

            ResultSet rs=
                    ps.executeQuery();

            if(rs.next()){

                a=
                new Appointment();

                a.setId(
                        rs.getInt("id")
                );

                a.setPatientId(
                        rs.getInt("patient_id")
                );

                a.setDoctorId(
                        rs.getInt("doctor_id")
                );

                a.setDate(
                        rs.getString("date")
                );

                a.setStatus(
                        rs.getString("status")
                );

            }

        }

        catch(Exception e){

            e.printStackTrace();

        }

        return a;

    }



    public boolean updateAppointment(
            Appointment a
    ){

        try{

            Connection con=
                    DBConnection.getConnection();

            PreparedStatement ps=
                    con.prepareStatement(

            "UPDATE appointment SET patient_id=?,doctor_id=?,date=?,status=? WHERE id=?"

            );

            ps.setInt(
                    1,
                    a.getPatientId()
            );

            ps.setInt(
                    2,
                    a.getDoctorId()
            );

            ps.setString(
                    3,
                    a.getDate()
            );

            ps.setString(
                    4,
                    a.getStatus()
            );

            ps.setInt(
                    5,
                    a.getId()
            );

            return ps.executeUpdate()>0;

        }

        catch(Exception e){

            e.printStackTrace();

        }

        return false;

    }



    public boolean updateStatus(
            int id,
            String status
    ){

        try{

            Connection con=
                    DBConnection.getConnection();

            PreparedStatement ps=
                    con.prepareStatement(

            "UPDATE appointment SET status=? WHERE id=?"

            );

            ps.setString(
                    1,
                    status
            );

            ps.setInt(
                    2,
                    id
            );

            return ps.executeUpdate()>0;

        }

        catch(Exception e){

            e.printStackTrace();

        }

        return false;

    }



    public boolean deleteAppointment(
            int id
    ){

        try{

            Connection con=
                    DBConnection.getConnection();

            PreparedStatement ps=
                    con.prepareStatement(

            "DELETE FROM appointment WHERE id=?"

            );

            ps.setInt(
                    1,
                    id
            );

            return ps.executeUpdate()>0;

        }

        catch(Exception e){

            e.printStackTrace();

        }

        return false;

    }

}