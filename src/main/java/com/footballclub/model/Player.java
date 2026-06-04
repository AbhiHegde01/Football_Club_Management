package com.footballclub.model;

public class Player {
    private int id;
    private String name;
    private String position;
    private String nationality;
    private int jerseyNumber;
    private String photoUrl;
    private int clubId;
    private boolean isStarter;
    private int rating;
    private int height;
    private int weight;
    private int lineupPosition;
    private int pac;
    private int sho;
    private int pas;
    private int dri;
    private int def;
    private int phy;
    private int goals;
    private int successfulPasses;
    private int goalsOutsideBox;
    private int penalties;

    public Player() {}

    public Player(int id, String name, String position, String nationality, int jerseyNumber, String photoUrl, int clubId, boolean isStarter, int rating, int height, int weight, int lineupPosition, int pac, int sho, int pas, int dri, int def, int phy) {
        this.id = id;
        this.name = name;
        this.position = position;
        this.nationality = nationality;
        this.jerseyNumber = jerseyNumber;
        this.photoUrl = photoUrl;
        this.clubId = clubId;
        this.isStarter = isStarter;
        this.rating = rating;
        this.height = height;
        this.weight = weight;
        this.lineupPosition = lineupPosition;
        this.pac = pac;
        this.sho = sho;
        this.pas = pas;
        this.dri = dri;
        this.def = def;
        this.phy = phy;
    }

    public Player(int id, String name, String position, String nationality, int jerseyNumber, String photoUrl, int clubId, boolean isStarter, int rating, int height, int weight, int lineupPosition, int pac, int sho, int pas, int dri, int def, int phy, int goals, int successfulPasses, int goalsOutsideBox, int penalties) {
        this(id, name, position, nationality, jerseyNumber, photoUrl, clubId, isStarter, rating, height, weight, lineupPosition, pac, sho, pas, dri, def, phy);
        this.goals = goals;
        this.successfulPasses = successfulPasses;
        this.goalsOutsideBox = goalsOutsideBox;
        this.penalties = penalties;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getPosition() { return position; }
    public void setPosition(String position) { this.position = position; }
    public String getNationality() { return nationality; }
    public void setNationality(String nationality) { this.nationality = nationality; }
    public int getJerseyNumber() { return jerseyNumber; }
    public void setJerseyNumber(int jerseyNumber) { this.jerseyNumber = jerseyNumber; }
    public String getPhotoUrl() { return photoUrl; }
    public void setPhotoUrl(String photoUrl) { this.photoUrl = photoUrl; }
    public int getClubId() { return clubId; }
    public void setClubId(int clubId) { this.clubId = clubId; }
    public boolean isStarter() { return isStarter; }
    public void setStarter(boolean starter) { isStarter = starter; }
    public int getRating() { return rating; }
    public void setRating(int rating) { this.rating = rating; }
    public int getHeight() { return height; }
    public void setHeight(int height) { this.height = height; }
    public int getWeight() { return weight; }
    public void setWeight(int weight) { this.weight = weight; }
    public int getLineupPosition() { return lineupPosition; }
    public void setLineupPosition(int lineupPosition) { this.lineupPosition = lineupPosition; }
    
    public int getPac() { return pac; }
    public void setPac(int pac) { this.pac = pac; }
    public int getSho() { return sho; }
    public void setSho(int sho) { this.sho = sho; }
    public int getPas() { return pas; }
    public void setPas(int pas) { this.pas = pas; }
    public int getDri() { return dri; }
    public void setDri(int dri) { this.dri = dri; }
    public int getDef() { return def; }
    public void setDef(int def) { this.def = def; }
    public int getPhy() { return phy; }
    public void setPhy(int phy) { this.phy = phy; }

    public int getGoals() { return goals; }
    public void setGoals(int goals) { this.goals = goals; }
    public int getSuccessfulPasses() { return successfulPasses; }
    public void setSuccessfulPasses(int successfulPasses) { this.successfulPasses = successfulPasses; }
    public int getGoalsOutsideBox() { return goalsOutsideBox; }
    public void setGoalsOutsideBox(int goalsOutsideBox) { this.goalsOutsideBox = goalsOutsideBox; }
    public int getPenalties() { return penalties; }
    public void setPenalties(int penalties) { this.penalties = penalties; }
}
