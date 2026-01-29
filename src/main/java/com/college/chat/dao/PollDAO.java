package com.college.chat.dao;

import com.college.chat.models.Poll;
import com.college.chat.utils.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PollDAO {

    public List<Poll> getAllPolls() throws SQLException {
        List<Poll> polls = new ArrayList<>();
        String sql = "SELECT * FROM polls ORDER BY created_at DESC";
        try (Connection conn = DBConnection.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Poll p = new Poll();
                p.setPollId(rs.getInt("poll_id"));
                p.setQuestion(rs.getString("question"));
                p.setOptions(getOptionsForPoll(p.getPollId()));
                polls.add(p);
            }
        }
        return polls;
    }

    private List<Poll.PollOption> getOptionsForPoll(int pollId) throws SQLException {
        List<Poll.PollOption> options = new ArrayList<>();
        String sql = "SELECT * FROM poll_options WHERE poll_id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, pollId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Poll.PollOption opt = new Poll.PollOption();
                    opt.setOptionId(rs.getInt("option_id"));
                    opt.setOptionText(rs.getString("option_text"));
                    opt.setVotes(rs.getInt("votes"));
                    options.add(opt);
                }
            }
        }
        return options;
    }

    public synchronized void vote(int pollId, String token, int optionId) throws SQLException {
        // We use synchronized to prevent race conditions on the vote count increment,
        // although DB transaction is better.
        String checkSql = "SELECT * FROM poll_votes WHERE poll_id = ? AND token = ?";
        String voteSql = "INSERT INTO poll_votes (poll_id, token, option_id) VALUES (?, ?, ?)";
        String updateSql = "UPDATE poll_options SET votes = votes + 1 WHERE option_id = ?";

        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try {
                try (PreparedStatement checkStmt = conn.prepareStatement(checkSql)) {
                    checkStmt.setInt(1, pollId);
                    checkStmt.setString(2, token);
                    if (checkStmt.executeQuery().next()) {
                        throw new SQLException("Already voted");
                    }
                }

                try (PreparedStatement voteStmt = conn.prepareStatement(voteSql)) {
                    voteStmt.setInt(1, pollId);
                    voteStmt.setString(2, token);
                    voteStmt.setInt(3, optionId);
                    voteStmt.executeUpdate();
                }

                try (PreparedStatement updateStmt = conn.prepareStatement(updateSql)) {
                    updateStmt.setInt(1, optionId);
                    updateStmt.executeUpdate();
                }

                conn.commit();
            } catch (Exception e) {
                conn.rollback();
                throw e;
            }
        }
    }

    public void createPoll(String question, String[] options) throws SQLException {
        String pollSql = "INSERT INTO polls (question) VALUES (?)";
        String optionSql = "INSERT INTO poll_options (poll_id, option_text) VALUES (?, ?)";

        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try {
                int pollId;
                try (PreparedStatement stmt = conn.prepareStatement(pollSql, Statement.RETURN_GENERATED_KEYS)) {
                    stmt.setString(1, question);
                    stmt.executeUpdate();
                    try (ResultSet rs = stmt.getGeneratedKeys()) {
                        if (rs.next())
                            pollId = rs.getInt(1);
                        else
                            throw new SQLException("Failed to create poll");
                    }
                }

                try (PreparedStatement optStmt = conn.prepareStatement(optionSql)) {
                    for (String optText : options) {
                        if (optText != null && !optText.trim().isEmpty()) {
                            optStmt.setInt(1, pollId);
                            optStmt.setString(2, optText.trim());
                            optStmt.executeUpdate();
                        }
                    }
                }
                conn.commit();
            } catch (Exception e) {
                conn.rollback();
                throw e;
            }
        }
    }
}
