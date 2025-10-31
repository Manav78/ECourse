package com.ecourse.backend;

public class Teacher {
    private String name;
    private String profession;
    private String img;

    public Teacher(String name, String profession, String img) {
        this.name = name;
        this.profession = profession;
        this.img = img;
    }
    
    public String getName() { return name; }
    public String getProfession() { return profession; }
    public String getImg() { return img; }
}
