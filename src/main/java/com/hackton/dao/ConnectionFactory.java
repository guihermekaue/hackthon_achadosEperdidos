package com.hackton.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConnectionFactory {

    private static final String URL =
        "jdbc:mysql://localhost:3306/achados_perdidos"
        + "?useSSL=false"
        + "&serverTimezone=America/Sao_Paulo";

    private static final String USER = "equipeone";
    private static final String PASSWORD = "equuipeone";

    private ConnectionFactory() {
    }

    public static Connection getConnection() throws SQLException {

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            return DriverManager.getConnection(
                URL,
                USER,
                PASSWORD
            );

        } catch (ClassNotFoundException e) {

            throw new SQLException(
                "Driver do MySQL não encontrado.",
                e
            );

        } catch (SQLException e) {

            System.out.println("ERRO AO CONECTAR NO BANCO:");
            e.printStackTrace();

            throw e;
        }
    }
}