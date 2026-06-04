package com.footballclub.model;

import java.sql.Time;
import java.util.Date;

public class PracticeSession {
    private int id;
    private Date sessionDate;
    private Time sessionTime;
    private String activity;
    private String description;

    public PracticeSession() {}

    public PracticeSession(int id, Date sessionDate, Time sessionTime, String activity, String description) {
        this.id = id;
        this.sessionDate = sessionDate;
        this.sessionTime = sessionTime;
        this.activity = activity;
        this.description = description;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public Date getSessionDate() { return sessionDate; }
    public void setSessionDate(Date sessionDate) { this.sessionDate = sessionDate; }
    public Time getSessionTime() { return sessionTime; }
    public void setSessionTime(Time sessionTime) { this.sessionTime = sessionTime; }
    public String getActivity() { return activity; }
    public void setActivity(String activity) { this.activity = activity; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
}
