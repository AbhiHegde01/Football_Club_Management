package com.footballclub.service;

import com.footballclub.dao.PracticeDAO;
import com.footballclub.model.PracticeSession;
import java.sql.SQLException;
import java.util.List;

public class PracticeService {
    private PracticeDAO practiceDAO;

    public PracticeService() {
        this.practiceDAO = new PracticeDAO();
    }

    public List<PracticeSession> getAllSessions() {
        return practiceDAO.selectAllSessions();
    }

    public void addSession(PracticeSession session) throws SQLException {
        practiceDAO.insertPractice(session);
    }

    public void deleteSession(int id) throws SQLException {
        practiceDAO.deleteSession(id);
    }
}
