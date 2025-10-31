package com.ecourse.backend;

public class Course {
    private String title;
    private int students;
    private String duration;
    private double rating;
    private double price;
    private String img;

    public Course(String title, int students, String duration, double rating, double price, String img) {
        this.title = title;
        this.students = students;
        this.duration = duration;
        this.rating = rating;
        this.price = price;
        this.img = img;
    }

    public String getTitle() { return title; }
    public int getStudents() { return students; }
    public String getDuration() { return duration; }
    public double getRating() { return rating; }
    public double getPrice() { return price; }
    public String getImg() { return img; }
}
