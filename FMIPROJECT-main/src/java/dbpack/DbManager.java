package dbpack;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class DbManager {
    Connection con=null;
    PreparedStatement ps=null;
    ResultSet rs=null;
    public DbManager(){
    try{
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
        con=DriverManager.getConnection(dbUrl, dbUser, dbPass);
    }
    catch(ClassNotFoundException e1){
        System.err.println("DbManager driver not found: " + e1.getMessage());
        e1.printStackTrace();
    }
    catch(SQLException e2){
        System.err.println("DbManager SQL connection failed: " + e2.getMessage());
        e2.printStackTrace();
    }
}
    
    public boolean insertUpdateDelete(String query1){
        if (con == null) return false;
        try
        {
            ps=con.prepareStatement(query1);
            if(ps.executeUpdate()>0)
            {
                return true;
            }
            else
            {
                return false;
            }
        }
        catch(SQLException e)
        {
            return false;
        }
    }
    
    public ResultSet select(String query){
        if (con == null) return null;
        try{
            ps=con.prepareStatement(query);
            rs=ps.executeQuery();
        }
        catch(SQLException e){
            e.printStackTrace();
        }
        return rs;
    }
}
