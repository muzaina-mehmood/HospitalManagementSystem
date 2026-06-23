package dao;

import model.Doctor;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DoctorDAO {

    public boolean addDoctor(Doctor doctor) {

        try {
            Connection con = DBConnection.getConnection();

            String sql =
                    "INSERT INTO doctor(name,specialization) VALUES(?,?)";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setString(1, doctor.getName());
            ps.setString(2, doctor.getSpecialization());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    public List<Doctor> getAllDoctors() {

        List<Doctor> list = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            Statement st = con.createStatement();

            ResultSet rs =
                    st.executeQuery("SELECT * FROM doctor");

            while (rs.next()) {

                Doctor d = new Doctor();

                d.setId(rs.getInt("id"));
                d.setName(rs.getString("name"));
                d.setSpecialization(
                        rs.getString("specialization"));

                list.add(d);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public boolean deleteDoctor(int id) {

        try {

            Connection con = DBConnection.getConnection();

            String sql =
                    "DELETE FROM doctor WHERE id=?";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setInt(1, id);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
    public boolean updateDoctor(Doctor doctor) {

    try {

        Connection con = DBConnection.getConnection();

        String sql =
            "UPDATE doctor SET name=?, specialization=? WHERE id=?";

        PreparedStatement ps =
            con.prepareStatement(sql);

        ps.setString(1, doctor.getName());
        ps.setString(2, doctor.getSpecialization());
        ps.setInt(3, doctor.getId());

        return ps.executeUpdate() > 0;

    } catch (Exception e) {
        e.printStackTrace();
    }

    return false;
}
}