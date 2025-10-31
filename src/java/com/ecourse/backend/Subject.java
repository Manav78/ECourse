package com.ecourse.backend;

public class Subject {
    private String name;
    private int courses;
    private String img;

    public Subject(String name, int courses, String img) {
        this.name = name;
        this.courses = courses;
        this.img = img;
    }
    
    public String getName() { return name; }
    public int getCourses() { return courses; }
    public String getImg() { return img; }
}
