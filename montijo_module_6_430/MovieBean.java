package csd430;

import java.io.Serializable;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * JavaBean component for retrieving movie primary keys and single movie records
 * from the maddisonmoviesdata table in the CSD430 MySQL database.
 */
public class MovieBean implements Serializable {

    private static final long serialVersionUID = 1L;

    // Database connection settings for CSD430 (permissions granted outside the bean)
    private static final String DB_URL =
            "jdbc:mysql://localhost:3306/CSD430?useSSL=false&serverTimezone=UTC";
    private static final String DB_USER = "student1";
    private static final String DB_PASS = "pass";
    private static final String DRIVER_CLASS = "com.mysql.cj.jdbc.Driver";

    // Bean property holding the selected primary key (movie_id)
    private Integer movieId;

    /**
     * Default no-arg constructor required by the JavaBean specification.
     */
    public MovieBean() {
    }

    public Integer getMovieId() {
        return movieId;
    }

    public void setMovieId(Integer movieId) {
        this.movieId = movieId;
    }

    /**
     * Opens a JDBC connection to the CSD430 database.
     */
    private Connection getConnection() throws ClassNotFoundException, SQLException {
        Class.forName(DRIVER_CLASS);
        return DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
    }

    /**
     * Retrieves all primary key values (movie_id) ordered ascending for the dropdown menu.
     */
    public List<Integer> getAllMovieIds() throws ClassNotFoundException, SQLException {
        List<Integer> ids = new ArrayList<>();
        String sql = "SELECT movie_id FROM maddisonmoviesdata ORDER BY movie_id ASC";

        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {

            while (rs.next()) {
                ids.add(rs.getInt("movie_id"));
            }
        }
        return ids;
    }

    /**
     * Retrieves a single movie record matching the specified primary key (movie_id).
     * Adjust column names below if any column in maddisoncreateTable.sql differs.
     */
    public Map<String, String> getMovieById(int id) throws ClassNotFoundException, SQLException {
        String sql = "SELECT movie_id, title, director, release_year, genre, rating "
                   + "FROM maddisonmoviesdata WHERE movie_id = ?";

        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, id);

            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    Map<String, String> record = new LinkedHashMap<>();
                    record.put("movie_id", String.valueOf(rs.getInt("movie_id")));
                    record.put("title", rs.getString("title"));
                    record.put("director", rs.getString("director"));
                    record.put("release_year", String.valueOf(rs.getInt("release_year")));
                    record.put("genre", rs.getString("genre"));
                    record.put("rating", String.valueOf(rs.getDouble("rating")));
                    return record;
                }
            }
        }
        return null;
    }
}