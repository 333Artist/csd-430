<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, csd430.MovieBean" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Select Movie Record to Update</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 820px; margin: 2rem auto; line-height: 1.5; background-color: #fafafa; }
        .box { background-color: #ffffff; border: 1px solid #cccccc; border-left: 4px solid #333; padding: 1rem 1.25rem; margin: 1rem 0; border-radius: 4px; }
        .form-row { margin: 1rem 0; }
        label { font-weight: bold; margin-right: 0.5rem; }
        select, button { padding: 0.45rem 0.75rem; font-size: 1rem; }
        .error { color: #900; font-weight: bold; }
    </style>
</head>
<body>
<%
    // Retrieve all primary keys (movie_id) using MovieBean
    MovieBean movieBean = new MovieBean();
    List<Integer> movieIds = null;
    String errorMessage = null;

    try {
        movieIds = movieBean.getAllMovieIds();
    } catch (Exception ex) {
        errorMessage = "Error loading movie IDs: " + ex.getMessage();
    }
%>
    <h1>CSD430 Movie Database — Select Record to Update</h1>

    <div class="box">
        <h2>Overall Data Description</h2>
        <p>
            Choose a <code>movie_id</code> primary key from the dropdown menu below to load its existing
            values from <strong>maddisonmoviesdata</strong> and update non-key fields.
        </p>
    </div>
<%
    if (errorMessage != null) {
%>
    <p class="error"><%= errorMessage %></p>
<%
    } else if (movieIds == null || movieIds.isEmpty()) {
%>
    <p>No movie records found in <strong>maddisonmoviesdata</strong>.</p>
<%
    } else {
%>
    <div class="box">
        <form action="editMovie.jsp" method="get">
            <div class="form-row">
                <label for="movieId">Select Movie ID:</label>
                <select id="movieId" name="movieId" required>
                    <option value="">-- Choose a Movie ID --</option>
<%
        for (Integer id : movieIds) {
%>
                    <option value="<%= id %>"><%= id %></option>
<%
        }
%>
                </select>
            </div>
            <button type="submit">Load Record for Editing</button>
        </form>
    </div>
<%
    }
%>
    <p><a href="index.jsp">Return to Module CRUD Deliverables Hub</a></p>
</body>
</html>