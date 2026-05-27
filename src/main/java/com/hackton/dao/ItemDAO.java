package com.hackton.dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.hackton.model.Item;

public class ItemDAO {

    // ==================== INSERT ====================

    public int insert(Item item) throws SQLException {

        String sql =
            "INSERT INTO item " +
            "(descricao, categoria, local_encontro, data_encontro, status, observacao) " +
            "VALUES (?, ?, ?, ?, ?, ?)";

        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {

            conn = ConnectionFactory.getConnection();

            ps = conn.prepareStatement(
                sql,
                Statement.RETURN_GENERATED_KEYS
            );

            ps.setString(1, item.getDescricao());
            ps.setString(2, item.getCategoria());
            ps.setString(3, item.getLocalEncontro());
            ps.setDate(4, Date.valueOf(item.getDataEncontro()));
            ps.setString(5, item.getStatus());
            ps.setString(6, item.getObservacao());

            ps.executeUpdate();

            rs = ps.getGeneratedKeys();

            if (rs.next()) {
                return rs.getInt(1);
            }

            return -1;

        } finally {

            close(rs);
            close(ps);
            close(conn);
        }
    }

    // ==================== SELECT ALL ====================

    public List<Item> findAll(
            String statusFilter,
            String searchTerm,
            String orderBy
    ) throws SQLException {

        StringBuilder sql =
            new StringBuilder("SELECT * FROM item WHERE 1=1");

        List<Object> params = new ArrayList<>();

        if (statusFilter != null && !statusFilter.isEmpty()) {

            sql.append(" AND status = ?");
            params.add(statusFilter);
        }

        if (searchTerm != null && !searchTerm.trim().isEmpty()) {

            sql.append(" AND descricao LIKE ?");
            params.add("%" + searchTerm.trim() + "%");
        }

        if ("data".equals(orderBy)) {

            sql.append(" ORDER BY data_encontro DESC");

        } else if ("categoria".equals(orderBy)) {

            sql.append(" ORDER BY categoria ASC, data_encontro DESC");

        } else {

            sql.append(" ORDER BY id DESC");
        }

        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {

            conn = ConnectionFactory.getConnection();

            ps = conn.prepareStatement(sql.toString());

            for (int i = 0; i < params.size(); i++) {

                ps.setObject(i + 1, params.get(i));
            }

            rs = ps.executeQuery();

            return mapResultSet(rs);

        } finally {

            close(rs);
            close(ps);
            close(conn);
        }
    }

    // ==================== SELECT BY ID ====================

    public Item findById(int id) throws SQLException {

        String sql = "SELECT * FROM item WHERE id = ?";

        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {

            conn = ConnectionFactory.getConnection();

            ps = conn.prepareStatement(sql);

            ps.setInt(1, id);

            rs = ps.executeQuery();

            List<Item> list = mapResultSet(rs);

            return list.isEmpty()
                ? null
                : list.get(0);

        } finally {

            close(rs);
            close(ps);
            close(conn);
        }
    }

    // ==================== UPDATE STATUS ====================

    public boolean updateStatus(
            int id,
            String novoStatus
    ) throws SQLException {

        String sql =
            "UPDATE item SET status = ? WHERE id = ?";

        Connection conn = null;
        PreparedStatement ps = null;

        try {

            conn = ConnectionFactory.getConnection();

            ps = conn.prepareStatement(sql);

            ps.setString(1, novoStatus);
            ps.setInt(2, id);

            return ps.executeUpdate() > 0;

        } finally {

            close(ps);
            close(conn);
        }
    }

    // ==================== DELETE ====================

    public boolean delete(int id) throws SQLException {

        String sql = "DELETE FROM item WHERE id = ?";

        Connection conn = null;
        PreparedStatement ps = null;

        try {

            conn = ConnectionFactory.getConnection();

            ps = conn.prepareStatement(sql);

            ps.setInt(1, id);

            return ps.executeUpdate() > 0;

        } finally {

            close(ps);
            close(conn);
        }
    }

    // ==================== MAP RESULT ====================

    private List<Item> mapResultSet(ResultSet rs)
            throws SQLException {

        List<Item> items = new ArrayList<>();

        while (rs.next()) {

            Item item = new Item();

            item.setId(rs.getInt("id"));
            item.setDescricao(rs.getString("descricao"));
            item.setCategoria(rs.getString("categoria"));
            item.setLocalEncontro(
                rs.getString("local_encontro")
            );

            Date sqlDate =
                rs.getDate("data_encontro");

            if (sqlDate != null) {

                item.setDataEncontro(
                    sqlDate.toLocalDate()
                );
            }

            item.setStatus(rs.getString("status"));
            item.setObservacao(
                rs.getString("observacao")
            );

            items.add(item);
        }

        return items;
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