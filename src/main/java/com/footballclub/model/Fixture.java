package com.footballclub.model;

import java.util.Date;

public class Fixture {
    private int id;
    private String opponent;
    private Date fixtureDate;
    private String venue;
    private String competition;
    private String result;

    public Fixture() {}

    public Fixture(int id, String opponent, Date fixtureDate, String venue, String competition, String result) {
        this.id = id;
        this.opponent = opponent;
        this.fixtureDate = fixtureDate;
        this.venue = venue;
        this.competition = competition;
        this.result = result;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getOpponent() { return opponent; }
    public void setOpponent(String opponent) { this.opponent = opponent; }
    public Date getFixtureDate() { return fixtureDate; }
    public void setFixtureDate(Date fixtureDate) { this.fixtureDate = fixtureDate; }
    public String getVenue() { return venue; }
    public void setVenue(String venue) { this.venue = venue; }
    public String getCompetition() { return competition; }
    public void setCompetition(String competition) { this.competition = competition; }
    public String getResult() { return result; }
    public void setResult(String result) { this.result = result; }
}
