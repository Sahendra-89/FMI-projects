package dbpack;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import javax.sql.rowset.CachedRowSet;
import javax.sql.rowset.RowSetProvider;

public class DbManager {
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    public String lastError = "";

    public DbManager() {
        try {
            Class.forName("com.mysql.jdbc.Driver");
            String dbUrl = System.getenv("DB_URL");
            String dbUser = System.getenv("DB_USER");
            String dbPass = System.getenv("DB_PASS");
            if (dbUrl == null || dbUrl.isEmpty()) {
                dbUrl = "jdbc:mysql://localhost:3307/fmidb?characterEncoding=utf-8";
            }
            if (dbUser == null) {
                dbUser = "root";
            }
            if (dbPass == null) {
                dbPass = "";
            }
            con = DriverManager.getConnection(dbUrl, dbUser, dbPass);
        } catch (ClassNotFoundException e1) {
            lastError = e1.getMessage();
            System.err.println("DbManager driver not found: " + lastError);
            e1.printStackTrace();
        } catch (SQLException e2) {
            lastError = e2.getMessage() + (e2.getCause() != null ? " | Cause: " + e2.getCause().toString() : "");
            System.err.println("DbManager SQL connection failed: " + lastError);
            e2.printStackTrace();
        }
    }

    public boolean insertUpdateDelete(String query1) {
        if (con == null) return false;
        try {
            ps = con.prepareStatement(query1);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            lastError = e.getMessage();
            System.err.println("DbManager update failed: " + lastError);
            return false;
        } finally {
            closeQuietly();
        }
    }

    public ResultSet select(String query) {
        if (con == null) return null;
        try {
            ps = con.prepareStatement(query);
            rs = ps.executeQuery();
            CachedRowSet crs = RowSetProvider.newFactory().createCachedRowSet();
            crs.populate(rs);
            return crs;
        } catch (SQLException e) {
            lastError = e.getMessage();
            System.err.println("DbManager select failed: " + lastError);
            e.printStackTrace();
            return null;
        } finally {
            closeQuietly();
        }
    }

    private void closeQuietly() {
        try { if (rs != null) rs.close(); } catch (SQLException ignored) {}
        try { if (ps != null) ps.close(); } catch (SQLException ignored) {}
        try { if (con != null) con.close(); } catch (SQLException ignored) {}
    }
}
