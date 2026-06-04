package com.footballclub.service;

import com.footballclub.dao.FixtureDAO;
import com.footballclub.model.Fixture;
import java.sql.SQLException;
import java.util.List;

public class FixtureService {
    private FixtureDAO fixtureDAO;

    public FixtureService() {
        this.fixtureDAO = new FixtureDAO();
    }

    public List<Fixture> getAllFixtures() {
        return fixtureDAO.selectAllFixtures();
    }

    public void addFixture(Fixture fixture) throws SQLException {
        fixtureDAO.insertFixture(fixture);
    }

    public void deleteFixture(int id) throws SQLException {
        fixtureDAO.deleteFixture(id);
    }

    public Fixture getFixtureById(int id) {
        return fixtureDAO.selectFixture(id);
    }
}
