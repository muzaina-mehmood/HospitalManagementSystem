package util;

public class Validator {

    // Check empty field
    public static boolean isEmpty(String value) {

        return value == null || value.trim().isEmpty();
    }

    // Name validation
    public static boolean isValidName(String name) {

        return name != null &&
               name.matches("[A-Za-z ]{3,50}");
    }

    // Age validation
    public static boolean isValidAge(int age) {

        return age > 0 && age <= 120;
    }

    // Gender validation
    public static boolean isValidGender(String gender) {

        return gender.equalsIgnoreCase("Male") ||
               gender.equalsIgnoreCase("Female") ||
               gender.equalsIgnoreCase("Other");
    }

    // Username validation
    public static boolean isValidUsername(String username) {

        return username != null &&
               username.matches("[A-Za-z0-9_]{4,20}");
    }

    // Password validation
    public static boolean isValidPassword(String password) {

        return password != null &&
               password.length() >= 6;
    }

    // Disease validation
    public static boolean isValidDisease(String disease) {

        return disease != null &&
               disease.length() >= 3;
    }

    // Specialization validation
    public static boolean isValidSpecialization(String specialization) {

        return specialization != null &&
               specialization.length() >= 3;
    }

    // Appointment Status Validation
    public static boolean isValidStatus(String status) {

        return status.equalsIgnoreCase("Pending") ||
               status.equalsIgnoreCase("Completed") ||
               status.equalsIgnoreCase("Cancelled");
    }
}