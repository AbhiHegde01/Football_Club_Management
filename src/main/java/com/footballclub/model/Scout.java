package com.footballclub.model;

public class Scout {
    private int id;
    private String name;
    private String region;
    private String targetPlayer;
    private String status;
    private double estimatedCost;

    public Scout() {}

    public Scout(int id, String name, String region, String targetPlayer, String status, double estimatedCost) {
        this.id = id;
        this.name = name;
        this.region = region;
        this.targetPlayer = targetPlayer;
        this.status = status;
        this.estimatedCost = estimatedCost;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getRegion() { return region; }
    public void setRegion(String region) { this.region = region; }
    public String getTargetPlayer() { return targetPlayer; }
    public void setTargetPlayer(String targetPlayer) { this.targetPlayer = targetPlayer; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public double getEstimatedCost() { return estimatedCost; }
    public void setEstimatedCost(double estimatedCost) { this.estimatedCost = estimatedCost; }
}
