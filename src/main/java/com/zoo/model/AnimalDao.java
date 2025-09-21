package com.zoo.model;

import com.zoo.util.DBUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class AnimalDao {
    // 根据分类获取动物列表
    public List<Animal> getAnimalsByCategory(String category) {
        String sql = "SELECT * FROM animals WHERE category = ?";
        String[] params = {category};
        List<Animal> animals = new ArrayList<>();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, category);
            rs = pstmt.executeQuery();
            while (rs.next()) {
                Animal animal = new Animal();
                animal.setId(rs.getInt("id"));
                animal.setName(rs.getString("name"));
                animal.setCategory(rs.getString("category"));
                animal.setHabitat(rs.getString("habitat"));
                animal.setDescription(rs.getString("description"));
                animal.setDetail(rs.getString("detail"));
                animal.setLifespan(rs.getString("lifespan"));
                animal.setDiet(rs.getString("diet"));
                animal.setDistribution(rs.getString("distribution"));
                animal.setConservationStatus(rs.getString("conservationStatus"));
                animal.setConservationlnfo(rs.getString("conservationlnfo"));
                animal.setLocation(rs.getString("location"));
                animal.setBestTime(rs.getString("bestTime"));
                animal.setInteraction(rs.getString("interaction"));
                animal.setIsEndangered(rs.getInt("isEndangered"));
                animal.setImageUrl(rs.getString("imageUrl"));
                animals.add(animal);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
        return animals;
    }

    // 获取所有动物列表
    public List<Animal> getAllAnimals() {
        String sql = "SELECT * FROM animals";
        String[] params = {};
        List<Animal> animals = new ArrayList<>();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement(sql);
            rs = pstmt.executeQuery();
            while (rs.next()) {
                Animal animal = new Animal();
                animal.setId(rs.getInt("id"));
                animal.setName(rs.getString("name"));
                animal.setCategory(rs.getString("category"));
                animal.setHabitat(rs.getString("habitat"));
                animal.setDescription(rs.getString("description"));
                animal.setDetail(rs.getString("detail"));
                animal.setLifespan(rs.getString("lifespan"));
                animal.setDiet(rs.getString("diet"));
                animal.setDistribution(rs.getString("distribution"));
                animal.setConservationStatus(rs.getString("conservationStatus"));
                animal.setConservationlnfo(rs.getString("conservationlnfo"));
                animal.setLocation(rs.getString("location"));
                animal.setBestTime(rs.getString("bestTime"));
                animal.setInteraction(rs.getString("interaction"));
                animal.setIsEndangered(rs.getInt("isEndangered"));
                animal.setImageUrl(rs.getString("imageUrl"));
                animals.add(animal);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
        System.out.println("查询到的动物数量：" + animals.size());
        return animals;
    }

    // 根据ID获取单个动物信息
    public Animal getAnimalById(int id) {
        String sql = "SELECT * FROM animals WHERE id = ?";
        String[] params = {String.valueOf(id)};
        Animal animal = null;
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, id);
            rs = pstmt.executeQuery();
            if (rs.next()) {
                animal = new Animal();
                animal.setId(rs.getInt("id"));
                animal.setName(rs.getString("name"));
                animal.setCategory(rs.getString("category"));
                animal.setHabitat(rs.getString("habitat"));
                animal.setDescription(rs.getString("description"));
                animal.setDetail(rs.getString("detail"));
                animal.setLifespan(rs.getString("lifespan"));
                animal.setDiet(rs.getString("diet"));
                animal.setDistribution(rs.getString("distribution"));
                animal.setConservationStatus(rs.getString("conservationStatus"));
                animal.setConservationlnfo(rs.getString("conservationlnfo"));
                animal.setLocation(rs.getString("location"));
                animal.setBestTime(rs.getString("bestTime"));
                animal.setInteraction(rs.getString("interaction"));
                animal.setIsEndangered(rs.getInt("isEndangered"));
                animal.setImageUrl(rs.getString("imageUrl"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
        return animal;
    }
}