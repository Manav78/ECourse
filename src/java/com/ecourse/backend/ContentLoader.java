package com.ecourse.backend;

import java.sql.*;
import java.util.*;
import java.util.logging.*;

public class ContentLoader {

    private static final Logger LOGGER = Logger.getLogger(ContentLoader.class.getName());

    private static final String SELECT_COURSES = "SELECT title, students, duration, price, rating, img FROM courses";
    private static final String SELECT_SUBJECTS = "SELECT name, courses_count, img FROM subjects";
    private static final String SELECT_TEACHERS = "SELECT name, profession, img FROM teachers";

    public List<Course> getCourses() {
        List<Course> list = new ArrayList<>();
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(SELECT_COURSES);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                Course c = new Course(
                    rs.getString("title"),
                    rs.getInt("students"),
                    rs.getString("duration"),
                    rs.getDouble("rating"),
                    rs.getDouble("price"),
                    rs.getString("img")
                );
                list.add(c);
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Error loading courses", e);
        }
        return list;
    }

    public List<Subject> getSubjects() {
        List<Subject> list = new ArrayList<>();
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(SELECT_SUBJECTS);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                Subject s = new Subject(
                    rs.getString("name"),
                    rs.getInt("courses_count"),
                    rs.getString("img")
                );
                list.add(s);
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Error loading subjects", e);
        }
        return list;
    }

    public List<Teacher> getTeachers() {
        List<Teacher> list = new ArrayList<>();
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(SELECT_TEACHERS);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                Teacher t = new Teacher(
                    rs.getString("name"),
                    rs.getString("profession"),
                    rs.getString("img")
                );
                list.add(t);
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Error loading teachers", e);
        }
        return list;
    }
}
