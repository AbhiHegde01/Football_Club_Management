package com.footballclub.service;

import com.footballclub.dao.ClubDAO;
import com.footballclub.model.Club;
import java.sql.SQLException;
import java.util.List;

public class ClubService {
    private ClubDAO clubDAO;

    public ClubService() {
        this.clubDAO = new ClubDAO();
    }

    public Club getClubInfo(int id) {
        return clubDAO.selectClub(id);
    }

    public List<Club> getAllClubs() {
        return clubDAO.selectAllClubs();
    }

    public void updateFormation(int clubId, String formation) throws SQLException {
        clubDAO.updateFormation(clubId, formation);
    }
}
