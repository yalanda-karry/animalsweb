package com.zoo.model;

import com.zoo.model.AnimalDao;
import com.zoo.model.Animal;

import java.util.List;

public class AnimalService {
    private AnimalDao animalDao = new AnimalDao();

    // 根据分类获取动物列表
    public List<Animal> getAnimalsByCategory(String category) {
        return animalDao.getAnimalsByCategory(category);
    }

    // 获取所有动物列表
    public List<Animal> getAllAnimals() {
        return animalDao.getAllAnimals();
    }

    // 根据ID获取单个动物信息
    public Animal getAnimalById(int id) {
        return animalDao.getAnimalById(id);
    }
}