package lk.tfc.dlblotterydraw.classes;

import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.Objects;
import javax.sql.DataSource;

public class DbConfig {
    private static final HikariDataSource dataSource;
    
    private static final org.slf4j.Logger log = org.slf4j.LoggerFactory.getLogger(DbConfig.class);
    
    private static final String JDBC_URL = "jdbc:mysql://" + getEnvVar("DLB_DB_URL");
    private static final String USERNAME = getEnvVar("DLB_DB_USER");
    private static final String PASSWORD = getEnvVar("DLB_DB_PASS");
    
    public static Connection getConnection() throws SQLException {
        return dataSource.getConnection();
    }
    
    static {
        HikariConfig config = new HikariConfig();

        config.setJdbcUrl(JDBC_URL);
        config.setUsername(USERNAME);
        config.setPassword(PASSWORD);

        config.setDriverClassName("com.mysql.cj.jdbc.Driver");

        // Optional tuning (recommended)
        config.setMaximumPoolSize(10);
        config.setMinimumIdle(2);
        config.setConnectionTimeout(30000);
        config.setIdleTimeout(600000);
        config.setMaxLifetime(1800000);

        dataSource = new HikariDataSource(config);
    }
    
    public static DataSource getDataSource() {
        return dataSource;
    }
    
    private static String getEnvVar(String name) {
        String v = System.getenv(name);
        log.error("Error ", "Missing required env var: " + name);
        return Objects.requireNonNull(v, "Missing required env var: " + name);
    }
}
