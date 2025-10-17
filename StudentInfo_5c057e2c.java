/**
 * Student class to represent a student with basic information and methods
 */
public class Student {
    // Private fields to store student information
    private String name;
    private int age;
    private String studentId;
    private String email;
    private double gpa;

    // Default constructor
    public Student() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.email = "";
        this.gpa = 0.0;
    }

    // Parameterized constructor
    public Student(String name, int age, String studentId, String email, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.email = email;
        this.gpa = gpa;
    }

    // Getter methods
    public String getName() {
        return name;
    }

    public int getAge() {
        return age;
    }

    public String getStudentId() {
        return studentId;
    }

    public String getEmail() {
        return email;
    }

    public double getGpa() {
        return gpa;
    }

    // Setter methods
    public void setName(String name) {
        this.name = name;
    }

    public void setAge(int age) {
        if (age > 0) { // Age should be positive
            this.age = age;
        }
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public void setEmail(String email) {
        if (email != null && email.contains("@")) { // Basic email validation
            this.email = email;
        }
    }

    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) { // GPA should be between 0.0 and 4.0
            this.gpa = gpa;
        }
    }

    // Method to check if student is eligible for honors (GPA > 3.5)
    public boolean isEligibleForHonors() {
        return gpa > 3.5;
    }

    // Method to determine student status based on GPA
    public String getStudentStatus() {
        if (gpa >= 3.7) {
            return "Dean's List";
        } else if (gpa >= 3.0) {
            return "Good Standing";
        } else if (gpa >= 2.0) {
            return "Academic Probation";
        } else {
            return "Academic Suspension";
        }
    }

    // Method to display student information
    public void displayInfo() {
        System.out.println("Student Information:");
        System.out.println("Name: " + name);
        System.out.println("Age: " + age);
        System.out.println("Student ID: " + studentId);
        System.out.println("Email: " + email);
        System.out.println("GPA: " + gpa);
        System.out.println("Honors Eligibility: " + (isEligibleForHonors() ? "Yes" : "No"));
        System.out.println("Status: " + getStudentStatus());
    }

    // Override toString method for better representation
    @Override
    public String toString() {
        return "Student{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", email='" + email + '\'' +
                ", gpa=" + gpa +
                '}';
    }

    // Override equals method
    @Override
    public boolean equals(Object obj) {
        if (this == obj) return true;
        if (obj == null || getClass() != obj.getClass()) return false;
        
        Student student = (Student) obj;
        
        if (age != student.age) return false;
        if (Double.compare(student.gpa, gpa) != 0) return false;
        if (name != null ? !name.equals(student.name) : student.name != null) return false;
        if (studentId != null ? !studentId.equals(student.studentId) : student.studentId != null) return false;
        return email != null ? email.equals(student.email) : student.email == null;
    }

    // Override hashCode method
    @Override
    public int hashCode() {
        int result;
        long temp;
        result = name != null ? name.hashCode() : 0;
        result = 31 * result + age;
        result = 31 * result + (studentId != null ? studentId.hashCode() : 0);
        result = 31 * result + (email != null ? email.hashCode() : 0);
        temp = Double.doubleToLongBits(gpa);
        result = 31 * result + (int) (temp ^ (temp >>> 32));
        return result;
    }

    // Main method for testing
    public static void main(String[] args) {
        // Create a student object
        Student student1 = new Student("Alice Johnson", 20, "S123456", "alice.johnson@university.edu", 3.8);
        
        // Display student information
        student1.displayInfo();
        
        System.out.println("\n" + student1.toString());
        
        // Test setter methods
        student1.setGpa(3.9);
        System.out.println("\nAfter updating GPA:");
        System.out.println("New GPA: " + student1.getGpa());
        System.out.println("New Status: " + student1.getStudentStatus());
        
        // Create another student
        Student student2 = new Student("Bob Smith", 19, "S789012", "bob.smith@university.edu", 2.7);
        System.out.println("\n" + student2.toString());
        System.out.println("Status: " + student2.getStudentStatus());
    }
}