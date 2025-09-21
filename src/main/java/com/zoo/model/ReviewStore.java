package com.zoo.model;

import com.zoo.model.Review;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

public class ReviewStore {
    private static final List<Review> reviews = new ArrayList<>();
    public static synchronized void addReview(Review review) {
        review.setId(UUID.randomUUID().toString());
        review.setCreateTime(new java.util.Date());
        reviews.add(0, review);
    }
    public static List<Review> getReviews() {
        return reviews;
    }
    public static List<Review> getAllReviews() {
        return new ArrayList<>(reviews);
    }
}