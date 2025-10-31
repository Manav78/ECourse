package com.ecourse.backend;

import java.util.List;
import java.util.Collections; 

public class User {
    private String id; 
    private String name;
    private String email;
    private List<String> enrolledCourses = Collections.emptyList(); 

    public User(String id, String name, String email) { 
        this.id = id;
        this.name = name;
        this.email = email;
    }

    public String getId() { return id; }
    public String getName() { return name; }
    public String getEmail() { return email; }
    
    public List<String> getEnrolledCourses() {
        return enrolledCourses;
    }

    public void setEnrolledCourses(List<String> enrolledCourses) {
        this.enrolledCourses = enrolledCourses;
    }
}
