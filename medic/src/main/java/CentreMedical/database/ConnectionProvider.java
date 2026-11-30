package CentreMedical.database;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

import com.typesafe.config.Config;
import com.typesafe.config.ConfigFactory;

/**
 * Fournit des connexions PostgreSQL à partir de application.properties.
 */
public class ConnectionProvider {

    // Charge automatiquement application.properties depuis le classpath
    private static final Config CONFIG = ConfigFactory.load();

    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("org.postgresql.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("Driver PostgreSQL introuvable", e);
        }
        String url = "jdbc:postgresql://" + CONFIG.getString("db.host") + ":"
                + CONFIG.getString("db.port") + "/" + CONFIG.getString("db.name");
        return DriverManager.getConnection(url, CONFIG.getString("db.user"), CONFIG.getString("db.password"));
    }
}
