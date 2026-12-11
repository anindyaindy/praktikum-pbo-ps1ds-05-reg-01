package classes;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class JDBC implements AutoCloseable {

    private Connection con;
    private PreparedStatement stmt;
    public boolean isConnected;
    public String message;

    public JDBC() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            String url = System.getenv().getOrDefault("PBO_DB_URL",
                    "jdbc:mysql://localhost:3306/test?useSSL=false&serverTimezone=Asia/Jakarta");
            String user = System.getenv().getOrDefault("PBO_DB_USER", "root");
            String password = System.getenv().getOrDefault("PBO_DB_PASSWORD", "");
            con = DriverManager.getConnection(url, user, password);
            isConnected = true;
            message = "Database Connected";
        } catch (ClassNotFoundException | SQLException e) {
            message = e.getMessage();
        }
    }

    public int runQuery(String query, Object... params) {
        if (!isConnected) {
            return -1;
        }
        try (PreparedStatement command = prepare(query, params)) {
            int result = command.executeUpdate();
            message = "Info: " + result + " rows affected";
            return result;
        } catch (SQLException e) {
            message = e.getMessage();
            return -1;
        }
    }

    public ResultSet getData(String query, Object... params) {
        if (!isConnected) {
            return null;
        }
        try {
            if (stmt != null) {
                stmt.close();
            }
            stmt = prepare(query, params);
            return stmt.executeQuery();
        } catch (SQLException e) {
            message = e.getMessage();
            return null;
        }
    }

    private PreparedStatement prepare(String query, Object... params) throws SQLException {
        PreparedStatement command = con.prepareStatement(query);
        try {
            for (int i = 0; i < params.length; i++) {
                command.setObject(i + 1, params[i]);
            }
            return command;
        } catch (SQLException e) {
            command.close();
            throw e;
        }
    }

    public void disconnect() {
        try (Connection connection = con; PreparedStatement command = stmt) {
            message = "Database Disconnected";
        } catch (SQLException e) {
            message = e.getMessage();
        } finally {
            isConnected = false;
            stmt = null;
            con = null;
        }
    }

    @Override
    public void close() {
        disconnect();
    }
}
