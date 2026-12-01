<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.Map, csd430.MovieBean" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Movie Record</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 820px; margin: 2rem auto; line-height: 1.5; background-color: #fafafa; }
        .box { background-color: #ffffff; border: 1px solid #cccccc; border-left: 4px solid #333; padding: 1rem 1.25rem; margin: 1rem 0; border-radius: 4px; }
        .form-row { margin-bottom: 0.85rem; }
        label { display: inline-block; width: 150px; font-weight: bold; }
        input[type="text"], input[type="number"] { width: 280px; padding: 0.4rem; }
        .locked-key { display: inline-block; padding: 0.35rem 0.65rem; background-color: #eeeeee; border: 1px solid #999; font-weight: bold; }
        button { padding: 0.5rem 1rem; font-size: 1rem; cursor: pointer; }
        .error { color: #900; font-weight: bold; }
    </style>
</head>
<body>
<%
    // Fetch selected movie record via MovieBean
    MovieBean movieBean = new MovieBean();
    Map<String, String> movie = null;
    String errorMessage = null;
    String idParam = request.getParameter("movieId");
    int movieId = 0;

    try {
        movieId = Integer.parseInt(idParam.trim());
        movieBean.setMovieId(movieId);
        movie = movieBean.getMovieById(movieId);
    } catch (Exception ex) {
        errorMessage = "Unable to load movie record: " + ex.getMessage();
    }
%>
    <h1>CSD430 Movie Database — Edit Record</h1>
<%
    if (errorMessage != null) {
%>
    <p class="error"><%= errorMessage %></p>
<%
    } else if (movie == null) {
%>
    <p class="error">No record found for Movie ID <%= movieId %>.</p>
<%
    } else {
%>
    <div class="box">
        <form action="processUpdateMovie.jsp" method="post">
            <div class="form-row">
                <label>Movie ID (Key):</label>
                <span class="locked-key"><%= movie.get("movie_id") %></span>
                <input type="hidden" name="movie_id" value="<%= movie.get("movie_id") %>">
            </div>
            <div class="form-row">
                <label for="title">Title:</label>
                <input type="text" id="title" name="title" maxlength="120" value="<%= movie.get("title") %>" required>
            </div>
            <div class="form-row">
                <label for="director">Director:</label>
                <input type="text" id="director" name="director" maxlength="100" value="<%= movie.get("director") %>" required>
            </div>
            <div class="form-row">
                <label for="release_year">Release Year:</label>
                <input type="number" id="release_year" name="release_year" min="1888" max="2100" value="<%= movie.get("release_year") %>" required>
            </div>
            <div class="form-row">
                <label for="genre">Genre:</label>
                <input type="text" id="genre" name="genre" maxlength="50" value="<%= movie.get("genre") %>" required>
            </div>
            <div class="form-row">
                <label for="rating">Rating:</label>
                <input type="number" id="rating" name="rating" step="0.1" min="0.0" max="10.0" value="<%= movie.get("rating") %>" required>
            </div>
            <button type="submit">Update Movie Record</button>
        </form>
    </div>
<%
    }
%>
    <p><a href="updateMovie.jsp">Choose Another Movie ID</a> | <a href="index.jsp">Return to Hub</a></p>
</body>
</html>