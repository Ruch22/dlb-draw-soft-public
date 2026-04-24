package lk.tfc.dlblotterydraw.classes;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DbConfig {
    
    private static final org.slf4j.Logger log = org.slf4j.LoggerFactory.getLogger(DbConfig.class);
    
    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/lottery_new";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "1234";
    
    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } 
        catch (ClassNotFoundException e) {
            log.info("MySQL JDBC Driver not found!");
            log.error("Error ", e);
            throw new SQLException("MySQL JDBC Driver not found!", e);
        }

        return DriverManager.getConnection(JDBC_URL, USERNAME, PASSWORD);
    }
}
