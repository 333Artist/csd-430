<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.Map, csd430.MovieBean" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Updated Movie Record</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 980px; margin: 2rem auto; line-height: 1.5; background-color: #fafafa; }
        .box { background-color: #ffffff; border: 1px solid #cccccc; border-left: 4px solid #333; padding: 1rem 1.25rem; margin: 1rem 0; border-radius: 4px; }
        table { border-collapse: collapse; width: 100%; margin-top: 1rem; background-color: #ffffff; }
        th, td { border: 1px solid #444; padding: 8px 10px; text-align: left; }
        thead th { background-color: #f0f0f0; }
        .status { font-weight: bold; color: #1b5e20; }
        .error { font-weight: bold; color: #900; }
    </style>
</head>
<body>
<%
    // Read submitted parameters and update record via MovieBean
    MovieBean movieBean = new MovieBean();
    boolean isUpdated = false;
    Map<String, String> updatedMovie = null;
    String errorMessage = null;
    int movieId = 0;

    try {
        movieId = Integer.parseInt(request.getParameter("movie_id").trim());
        String title = request.getParameter("title").trim();
        String director = request.getParameter("director").trim();
        int releaseYear = Integer.parseInt(request.getParameter("release_year").trim());
        String genre = request.getParameter("genre").trim();
        double rating = Double.parseDouble(request.getParameter("rating").trim());

        movieBean.setMovieId(movieId);
        isUpdated = movieBean.updateMovie(movieId, title, director, releaseYear, genre, rating);

        if (isUpdated) {
            updatedMovie = movieBean.getMovieById(movieId);
        }
    } catch (Exception ex) {
        errorMessage = "Error updating movie record: " + ex.getMessage();
    }
%>
    <h1>CSD430 Movie Database — Updated Record Result</h1>
<%
    if (errorMessage != null) {
%>
    <p class="error"><%= errorMessage %></p>
<%
    } else if (!isUpdated || updatedMovie == null) {
%>
    <p class="error">No record was updated for Movie ID <%= movieId %>.</p>
<%
    } else {
%>
    <div class="box">
        <p class="status">Record updated successfully in maddisonmoviesdata.</p>
    </div>

    <table>
        <thead>
            <tr>
                <th>movie_id (INT)</th>
                <th>title (VARCHAR)</th>
                <th>director (VARCHAR)</th>
                <th>release_year (INT)</th>
                <th>genre (VARCHAR)</th>
                <th>rating (DECIMAL)</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td><%= updatedMovie.get("movie_id") %></td>
                <td><%= updatedMovie.get("title") %></td>
                <td><%= updatedMovie.get("director") %></td>
                <td><%= updatedMovie.get("release_year") %></td>
                <td><%= updatedMovie.get("genre") %></td>
                <td><%= updatedMovie.get("rating") %></td>
            </tr>
        </tbody>
    </table>
<%
    }
%>
    <p><a href="updateMovie.jsp">Update Another Record</a> | <a href="index.jsp">Return to Module CRUD Deliverables Hub</a></p>
</body>
</html>