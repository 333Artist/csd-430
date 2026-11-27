<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, java.net.URLEncoder" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Movie Record &amp; View All Records (CSD430)</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 1000px; margin: 2rem auto; line-height: 1.5; }
        table { border-collapse: collapse; width: 100%; margin-top: 1rem; }
        th, td { border: 1px solid #444; padding: 8px 10px; text-align: left; }
        thead th { background-color: #f0f0f0; }
        .box { background-color: #f9f9f9; border-left: 4px solid #333; padding: 0.75rem 1rem; margin: 1rem 0; }
        .form-row { margin-bottom: 0.75rem; }
        label { display: inline-block; width: 130px; font-weight: bold; }
        .status { font-weight: bold; color: #1b5e20; }
        .error { font-weight: bold; color: #900; }
    </style>
</head>
<body>
<%
    // Database connection configuration for CSD430
    String dbUrl = "jdbc:mysql://localhost:3306/CSD430?useSSL=false&serverTimezone=UTC";
    String dbUser = "student1";
    String dbPass = "pass";
    String driverClass = "com.mysql.cj.jdbc.Driver";

    String errorMessage = null;

    // Handle POST submission to insert a new movie record, then redirect to GET (PRG pattern)
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String title = request.getParameter("title");
        String director = request.getParameter("director");
        String releaseYearStr = request.getParameter("release_year");
        String genre = request.getParameter("genre");
        String ratingStr = request.getParameter("rating");

        Connection insertConn = null;
        PreparedStatement insertStmt = null;
        ResultSet generatedKeys = null;

        try {
            int releaseYear = Integer.parseInt(releaseYearStr.trim());
            double rating = Double.parseDouble(ratingStr.trim());

            Class.forName(driverClass);
            insertConn = DriverManager.getConnection(dbUrl, dbUser, dbPass);

            // movie_id is AUTO_INCREMENT in maddisonmoviesdata and is assigned upon insert
            String insertSql = "INSERT INTO maddisonmoviesdata (title, director, release_year, genre, rating) "
                             + "VALUES (?, ?, ?, ?, ?)";
            insertStmt = insertConn.prepareStatement(insertSql, Statement.RETURN_GENERATED_KEYS);
            insertStmt.setString(1, title.trim());
            insertStmt.setString(2, director.trim());
            insertStmt.setInt(3, releaseYear);
            insertStmt.setString(4, genre.trim());
            insertStmt.setDouble(5, rating);

            int rowsAffected = insertStmt.executeUpdate();
            int assignedId = 0;

            if (rowsAffected > 0) {
                generatedKeys = insertStmt.getGeneratedKeys();
                if (generatedKeys.next()) {
                    assignedId = generatedKeys.getInt(1);
                }
            }

            // Close insert resources before redirecting
            if (generatedKeys != null) {
                try { generatedKeys.close(); } catch (SQLException ignored) {}
            }
            if (insertStmt != null) {
                try { insertStmt.close(); } catch (SQLException ignored) {}
            }
            if (insertConn != null) {
                try { insertConn.close(); } catch (SQLException ignored) {}
            }

            // Redirect to GET so pressing browser Reload does not resubmit the POST insert
            String redirectUrl = request.getRequestURI()
                               + "?added=1"
                               + "&id=" + assignedId
                               + "&title=" + URLEncoder.encode(title.trim(), "UTF-8")
                               + "&director=" + URLEncoder.encode(director.trim(), "UTF-8")
                               + "&release_year=" + URLEncoder.encode(String.valueOf(releaseYear), "UTF-8")
                               + "&genre=" + URLEncoder.encode(genre.trim(), "UTF-8")
                               + "&rating=" + URLEncoder.encode(String.format("%.1f", rating), "UTF-8");
            response.sendRedirect(redirectUrl);
            return;
        } catch (NumberFormatException nfe) {
            errorMessage = "Please enter a valid integer for Release Year and a valid number for Rating.";
        } catch (Exception ex) {
            errorMessage = "Error inserting record: " + ex.getMessage();
        } finally {
            if (generatedKeys != null) {
                try { generatedKeys.close(); } catch (SQLException ignored) {}
            }
            if (insertStmt != null) {
                try { insertStmt.close(); } catch (SQLException ignored) {}
            }
            if (insertConn != null) {
                try { insertConn.close(); } catch (SQLException ignored) {}
            }
        }
    }

    // Read optional confirmation parameters after a successful POST -> GET redirect
    String addedParam = request.getParameter("added");
    String addedId = request.getParameter("id");
    String addedTitle = request.getParameter("title");
    String addedDirector = request.getParameter("director");
    String addedYear = request.getParameter("release_year");
    String addedGenre = request.getParameter("genre");
    String addedRating = request.getParameter("rating");
%>

    <!-- Title and Overall Data Description -->
    <h1>CSD430 Movie Database — Add Record &amp; View All Records</h1>

    <div class="box">
        <h2>Overall Data Description</h2>
        <p>
            This application manages records in the <strong>maddisonmoviesdata</strong> table within the
            <strong>CSD430</strong> MySQL database. Submitting the form inserts a new movie entry, assigns the
            next <code>movie_id</code> primary key, redirects to a clean <code>GET</code> view so refreshing
            does not duplicate records, and displays all rows in the table below.
        </p>
    </div>

    <!-- User Input Form for Adding a New Record -->
    <h2>Add a New Movie Record</h2>
    <form method="post" action="">
        <div class="form-row">
            <label for="title">Title:</label>
            <input type="text" id="title" name="title" maxlength="120" required>
        </div>
        <div class="form-row">
            <label for="director">Director:</label>
            <input type="text" id="director" name="director" maxlength="100" required>
        </div>
        <div class="form-row">
            <label for="release_year">Release Year:</label>
            <input type="number" id="release_year" name="release_year" min="1888" max="2100" required>
        </div>
        <div class="form-row">
            <label for="genre">Genre:</label>
            <input type="text" id="genre" name="genre" maxlength="50" required>
        </div>
        <div class="form-row">
            <label for="rating">Rating:</label>
            <input type="number" id="rating" name="rating" step="0.1" min="0.0" max="10.0" required>
        </div>
        <button type="submit">Add Movie Record</button>
    </form>

<%
    // Render validation/insert errors or post-redirect record confirmation outside scriptlet HTML tags
    if (errorMessage != null) {
%>
    <p class="error"><%= errorMessage %></p>
<%
    } else if ("1".equals(addedParam)) {
%>
    <div class="box">
        <h2>Record Description</h2>
        <p class="status">New movie record inserted successfully.</p>
        <p>
            Assigned Primary Key (<code>movie_id</code>): <strong><%= addedId %></strong>
            — Title: <strong><%= addedTitle %></strong>,
            Director: <strong><%= addedDirector %></strong>,
            Release Year: <strong><%= addedYear %></strong>,
            Genre: <strong><%= addedGenre %></strong>,
            Rating: <strong><%= addedRating %></strong>.
        </p>
    </div>
<%
    }
%>

    <!-- Field Descriptions -->
    <div class="box">
        <h2>Field Descriptions</h2>
        <ul>
            <li><strong>Movie ID (<code>movie_id</code>):</strong> Auto-incremented primary key assigned upon record insertion.</li>
            <li><strong>Title (<code>title</code>):</strong> Official title of the film.</li>
            <li><strong>Director (<code>director</code>):</strong> Primary director of the film.</li>
            <li><strong>Release Year (<code>release_year</code>):</strong> Four-digit year the movie was released.</li>
            <li><strong>Genre (<code>genre</code>):</strong> Genre or classification of the movie.</li>
            <li><strong>Rating (<code>rating</code>):</strong> Decimal rating score (for example, <code>8.5</code>).</li>
        </ul>
    </div>

    <!-- All Records Display Table -->
    <h2>All Movie Records</h2>
    <table>
        <thead>
            <tr>
                <th>Movie ID</th>
                <th>Title</th>
                <th>Director</th>
                <th>Release Year</th>
                <th>Genre</th>
                <th>Rating</th>
            </tr>
        </thead>
        <tbody>
<%
    // Query and render all rows currently stored in maddisonmoviesdata
    Connection selectConn = null;
    Statement selectStmt = null;
    ResultSet rs = null;

    try {
        Class.forName(driverClass);
        selectConn = DriverManager.getConnection(dbUrl, dbUser, dbPass);
        selectStmt = selectConn.createStatement();
        rs = selectStmt.executeQuery(
            "SELECT movie_id, title, director, release_year, genre, rating "
          + "FROM maddisonmoviesdata ORDER BY movie_id ASC"
        );

        while (rs.next()) {
            int rowId = rs.getInt("movie_id");
            String rowTitle = rs.getString("title");
            String rowDirector = rs.getString("director");
            int rowYear = rs.getInt("release_year");
            String rowGenre = rs.getString("genre");
            double rowRating = rs.getDouble("rating");
%>
            <tr>
                <td><%= rowId %></td>
                <td><%= rowTitle %></td>
                <td><%= rowDirector %></td>
                <td><%= rowYear %></td>
                <td><%= rowGenre %></td>
                <td><%= String.format("%.1f", rowRating) %></td>
            </tr>
<%
        }
    } catch (Exception ex) {
%>
            <tr>
                <td colspan="6" class="error">Unable to load records: <%= ex.getMessage() %></td>
            </tr>
<%
    } finally {
        if (rs != null) {
            try { rs.close(); } catch (SQLException ignored) {}
        }
        if (selectStmt != null) {
            try { selectStmt.close(); } catch (SQLException ignored) {}
        }
        if (selectConn != null) {
            try { selectConn.close(); } catch (SQLException ignored) {}
        }
    }
%>
        </tbody>
    </table>

    <p><a href="index.jsp">Return to Module Index</a></p>
</body>
</html>