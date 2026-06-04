package com.footballclub.model;

public class Manager {
    private int id;
    private String name;
    private String nationality;
    private String style;

    public Manager() {}

    public Manager(int id, String name, String nationality, String style) {
        this.id = id;
        this.name = name;
        this.nationality = nationality;
        this.style = style;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getNationality() { return nationality; }
    public void setNationality(String nationality) { this.nationality = nationality; }
    public String getStyle() { return style; }
    public void setStyle(String style) { this.style = style; }
}
