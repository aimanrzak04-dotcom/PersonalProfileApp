package com.profile.model;

import java.io.Serializable;

public class ProfileItem implements Serializable {
    // ADD ID field
    private int id;
    private String name;
    private String studentId;
    private String program;
    private String email;
    private String hobbies;
    private String introduction;
    
    // ADD DEFAULT CONSTRUCTOR 
    public ProfileItem() {}
    
    // Existing constructor (keep it)
    public ProfileItem(String name, String studentId, String program, 
                      String email, String hobbies, String introduction) {
        this.name = name;
        this.studentId = studentId;
        this.program = program;
        this.email = email;
        this.hobbies = hobbies;
        this.introduction = introduction;
    }
    
    // ADD NEW CONSTRUCTOR with ID
    public ProfileItem(int id, String name, String studentId, String program,
                      String email, String hobbies, String introduction) {
        this.id = id;
        this.name = name;
        this.studentId = studentId;
        this.program = program;
        this.email = email;
        this.hobbies = hobbies;
        this.introduction = introduction;
    }
    
    // ADD SETTERS (REQUIRED for JavaBean)
    public void setId(int id) { this.id = id; }
    public void setName(String name) { this.name = name; }
    public void setStudentId(String studentId) { this.studentId = studentId; }
    public void setProgram(String program) { this.program = program; }
    public void setEmail(String email) { this.email = email; }
    public void setHobbies(String hobbies) { this.hobbies = hobbies; }
    public void setIntroduction(String introduction) { this.introduction = introduction; }
    
    // Keep existing GETTERS
    public int getId() { return id; }
    public String getName() { return name; }
    public String getStudentId() { return studentId; }
    public String getProgram() { return program; }
    public String getEmail() { return email; }
    public String getHobbies() { return hobbies; }
    public String getIntroduction() { return introduction; }
    
    // Optional: Add toString() method for debugging
    @Override
    public String toString() {
        return "ProfileItem [id=" + id + ", name=" + name + ", studentId=" + studentId + 
               ", program=" + program + ", email=" + email + ", hobbies=" + hobbies + 
               ", introduction=" + introduction + "]";
    }
}