package model;

public class Patient {

    private int id;
    private String name;
    private int age;
    private String gender;
    private String disease;
    private String status;

    public Patient() {
    }

    public Patient(String name, int age, String gender, String disease, String status) {
        this.name = name;
        this.age = age;
        this.gender = gender;
        this.disease = disease;
        this.status = status;
    }

    // ================= ID =================
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    // ================= NAME =================
    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    // ================= AGE =================
    public int getAge() {
        return age;
    }

    public void setAge(int age) {
        this.age = age;
    }

    // ================= GENDER =================
    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }

    // ================= DISEASE =================
    public String getDisease() {
        return disease;
    }

    public void setDisease(String disease) {
        this.disease = disease;
    }

    // ================= STATUS =================
    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}