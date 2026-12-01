<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>CSD430 - Module CRUD Deliverables</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 760px; margin: 2rem auto; line-height: 1.6; background-color: #fafafa; }
        .card { background: #ffffff; border: 1px solid #cccccc; border-radius: 6px; padding: 1.5rem; }
        ul { padding-left: 1.25rem; }
        li { margin: 0.6rem 0; }
        a { color: #0b57d0; text-decoration: none; font-weight: bold; }
        a:hover { text-decoration: underline; }
    </style>
</head>
<body>
    <div class="card">
        <h1>CSD430 Movie Database — Module CRUD Deliverables</h1>
        <p>Select a deliverable below to manage records in <strong>maddisonmoviesdata</strong>:</p>
        <ul>
            <li><a href="displayMovie.jsp">Read / Lookup Movie by Primary Key</a></li>
            <li><a href="createMovie.jsp">Create Movie Record</a></li>
            <li><a href="updateMovie.jsp">Update Movie Record (Select Key)</a></li>
            <li><a href="deleteMovie.jsp">Delete Movie Record</a></li>
        </ul>
    </div>
</body>
</html>