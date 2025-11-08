package pck;
import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnect {
    private static Connection con;

    public static Connection getCon() {
        try {
            if (con == null || con.isClosed()) {
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/3RI3", "root", "Rahul@2225");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return con;
    }
}

