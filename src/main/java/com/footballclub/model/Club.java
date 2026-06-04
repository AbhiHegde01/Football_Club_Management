package com.footballclub.model;

public class Club {
    private int id;
    private String name;
    private int foundedYear;
    private String stadium;
    private String city;
    private String formation;

    public Club() {}

    public Club(int id, String name, int foundedYear, String stadium, String city, String formation) {
        this.id = id;
        this.name = name;
        this.foundedYear = foundedYear;
        this.stadium = stadium;
        this.city = city;
        this.formation = formation;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public int getFoundedYear() { return foundedYear; }
    public void setFoundedYear(int foundedYear) { this.foundedYear = foundedYear; }
    public String getStadium() { return stadium; }
    public void setStadium(String stadium) { this.stadium = stadium; }
    public String getCity() { return city; }
    public void setCity(String city) { this.city = city; }
    public String getFormation() { return formation; }
    public void setFormation(String formation) { this.formation = formation; }
}
