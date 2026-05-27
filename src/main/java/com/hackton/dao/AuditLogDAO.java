package com.hackton.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.hackton.model.AuditLog;

public class AuditLogDAO {

    // ==================== INSERT ====================

    public void insert(AuditLog log) throws SQLException {

        String sql =
            "INSERT INTO audit_log " +
            "(item_id, acao, detalhes) " +
            "VALUES (?, ?, ?)";

        Connection conn = null;
        PreparedStatement ps = null;

        try {

            conn = ConnectionFactory.getConnection();

            ps = conn.prepareStatement(sql);

            ps.setInt(1, log.getItemId());
            ps.setString(2, log.getAcao());
            ps.setString(3, log.getDetalhes());

            ps.executeUpdate();

        } finally {

            close(ps);
            close(conn);
        }
    }

    // ==================== SELECT ====================

    public List<AuditLog> findByItemId(int itemId)
            throws SQLException {

        String sql =
            "SELECT * FROM audit_log " +
            "WHERE item_id = ? " +
            "ORDER BY data_hora DESC";

        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {

            conn = ConnectionFactory.getConnection();

            ps = conn.prepareStatement(sql);

            ps.setInt(1, itemId);

            rs = ps.executeQuery();

            List<AuditLog> logs = new ArrayList<>();

            while (rs.next()) {

                AuditLog log = new AuditLog();

                log.setId(rs.getInt("id"));
                log.setItemId(rs.getInt("item_id"));
                log.setAcao(rs.getString("acao"));
                log.setDetalhes(rs.getString("detalhes"));

                Timestamp ts =
                    rs.getTimestamp("data_hora");

                if (ts != null) {

                    log.setDataHora(
                        ts.toLocalDateTime()
                    );
                }

                logs.add(log);
            }

            return logs;

        } finally {

            close(rs);
            close(ps);
            close(conn);
        }
    }

    // ==================== CLOSE HELPERS ====================

    private void close(Connection conn) {

        try {

            if (conn != null) {
                conn.close();
            }

        } catch (SQLException e) {

            e.printStackTrace();
        }
    }

    private void close(PreparedStatement ps) {

        try {

            if (ps != null) {
                ps.close();
            }

        } catch (SQLException e) {

            e.printStackTrace();
        }
    }

    private void close(ResultSet rs) {

        try {

            if (rs != null) {
                rs.close();
            }

        } catch (SQLException e) {

            e.printStackTrace();
        }
    }
}