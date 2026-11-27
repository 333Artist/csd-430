<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, java.util.Map, csd430.MovieBean" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Movie Record Lookup by Primary Key</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 960px; margin: 2rem auto; line-height: 1.5; }
        table { border-collapse: collapse; width: 100%; margin-top: 1rem; }
        th, td { border: 1px solid #444; padding: 8px 10px; text-align: left; }
        thead th { background-color: #f0f0f0; }
        .box { background-color: #f9f9f9; border-left: 4px solid #333; padding: 0.75rem 1rem; margin: 1rem 0; }
        .error { color: #900; font-weight: bold; }
    </style>
</head>
<body>
    <%
        // Instantiate MovieBean and retrieve all primary key values (movie_id)
        MovieBean movieBean = new MovieBean();
        List<Integer> movieIds = null;
        String errorMessage = null;
        Map<String, String> selectedMovie = null;
        String selectedIdParam = request.getParameter("movieId");
        Integer selectedId = null;

        try {
            movieIds = movieBean.getAllMovieIds();

            // If the user submitted a movie_id from the dropdown, fetch that single record
            if (selectedIdParam != null && !selectedIdParam.trim().isEmpty()) {
                selectedId = Integer.parseInt(selectedIdParam.trim());
                movieBean.setMovieId(selectedId);
                selectedMovie = movieBean.getMovieById(selectedId);
            }
        } catch (Exception ex) {
            errorMessage = "Error accessing database records: " + ex.getMessage();
        }
    %>

    <!-- Page Title and Overall Data Description -->
    <h1>CSD430 Movie Database — Single Record Lookup</h1>

    <div class="box">
        <h2>Overall Data Description</h2>
        <p>
            This page retrieves movie catalog records from the <strong>maddisonmoviesdata</strong> table
            inside the <strong>CSD430</strong> MySQL database via the <strong>MovieBean</strong> JavaBean.
            Select a primary key (<code>movie_id</code>) from the dropdown menu to view its full record.
        </p>
    </div>

    <!-- HTML Form with Dropdown Menu of Primary Keys -->
    <form action="displayMovie.jsp" method="post">
        <label for="movieId"><strong>Select Movie ID (Primary Key):</strong></label>
        <select id="movieId" name="movieId" required>
            <option value="">-- Choose a Movie ID --</option>
    <%
        // Populate dropdown options from primary keys returned by MovieBean
        if (movieIds != null) {
            for (Integer id : movieIds) {
                boolean isSelected = (selectedId != null && selectedId.equals(id));
    %>
            <option value="<%= id %>" <%= isSelected ? "selected" : "" %>><%= id %></option>
    <%
            }
        }
    %>
        </select>
        <button type="submit">Lookup Record</button>
    </form>

    <%
        // Display error message if a database or parsing error occurred
        if (errorMessage != null) {
    %>
        <p class="error"><%= errorMessage %></p>
    <%
        // Display selected movie record in a table with thead and separate columns
        } else if (selectedMovie != null) {
    %>
        <div class="box">
            <h2>Record Description</h2>
            <p>
                Displaying single movie record matching primary key <code>movie_id</code> =
                <strong><%= selectedMovie.get("movie_id") %></strong>.
            </p>
        </div>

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
                <tr>
                    <td><%= selectedMovie.get("movie_id") %></td>
                    <td><%= selectedMovie.get("title") %></td>
                    <td><%= selectedMovie.get("director") %></td>
                    <td><%= selectedMovie.get("release_year") %></td>
                    <td><%= selectedMovie.get("genre") %></td>
                    <td><%= selectedMovie.get("rating") %></td>
                </tr>
            </tbody>
        </table>
    <%
        } else if (selectedIdParam != null && !selectedIdParam.trim().isEmpty()) {
    %>
        <p>No movie record was found for ID <strong><%= selectedIdParam %></strong>.</p>
    <%
        }
    %>

    <!-- Field Descriptions -->
    <div class="box">
        <h2>Field Descriptions</h2>
        <ul>
            <li><strong>Movie ID (<code>movie_id</code>):</strong> Unique primary key identifying each movie record.</li>
            <li><strong>Title (<code>title</code>):</strong> Official name of the movie.</li>
            <li><strong>Director (<code>director</code>):</strong> Primary director of the film.</li>
            <li><strong>Release Year (<code>release_year</code>):</strong> Year the movie was released.</li>
            <li><strong>Genre (<code>genre</code>):</strong> Genre or category classification of the movie.</li>
            <li><strong>Rating (<code>rating</code>):</strong> Numeric score or rating assigned to the movie.</li>
        </ul>
    </div>

    <p><a href="index.jsp">&larr; Back to Module CRUD Deliverables Hub</a></p>
</body>
</html>