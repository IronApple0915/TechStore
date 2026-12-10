/**
 * Project: JavaTechStore
 * Purpose Details: A Mock Tech Store
 * Course: Java Programming
 * Author: Alex Beauchamp
 * Date Developed: 12/07/2026
 * Last Date Changed: 12/09/2026
 * Revision: 1.0
 */

package core;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import org.flywaydb.core.Flyway;

public final class DB {

    private static final String URL = System.getProperty(
            "techstore.db",
            "jdbc:derby:" + System.getProperty("user.home").replace('\\', '/') + "/techstoredb;create=true"
    );

    private DB() {
        try {
            Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
        } catch (ClassNotFoundException e) {
            throw new IllegalStateException("Derby embedded driver not found on the classpath", e);
        }
        Flyway flyway = new Flyway();
        flyway.setDataSource(URL, null, null);
        flyway.setLocations("db/migrations");
        flyway.migrate();
    }

    private static class Holder {
        static final DB INSTANCE = new DB();
    }

    public static DB getInstance() {
        return Holder.INSTANCE;
    }

    public Connection connect() throws SQLException {
        return DriverManager.getConnection(URL);
    }
}
