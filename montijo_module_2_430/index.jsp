//Maddison Montijo//Module 2.2//430

<%@ page contentType="text.html;charset-UTF8" language="java"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Classic Sci-Fi Literature Catalog</title>
    <!-- Linking External CSS Sheet-->
     <link rel="stylesheet" type="text/css" href="styles.css">
</head>
<body>
    <div>
        <%-- Overall Data Description & Title --%>
        <h1>Sci-Fi Literature Catalog</h1>    
        <p class="description">
            <strong>Overview:</strong> This dynamic page displays a curated collection of foundational science fiction books that shaped the genre, processed server-side using Java JSP Scriptlets.
        </p>
        <%-- Java Code Block (Scriplet) for Data Intialization --%>
        <% 
        //Defining a 2D array representing 5 records with 3 fields each.
        //Fields: [0] Book Title, [1] Author, [2] Publication Year
        String[][] sciFiBooks = {
            {"Dune", "Frank Herbert","1965"},
            {"Neuromancer", "William Gibson","1984"},
            {"Foundation", "Issac Asimov","1951"},
            {"Snow Crash", "Neal Stephenson","1992"},
            {"Hyperion", "Dan Simmons","1989"}
        };

        //Category Grouping Variable
        String categoryName = "Masterworks of Science Fiction";
        %>

    </div>

    <%-- Topical Category Header --%>
    <h2> Category : <%= categoryName %></h2>

    <%-- Data Display Table (All HTML tags strictly outside scriptlets) --%>
    <table>
        <thead>
            <tr>
                <th>Book Title</th>
                <th>Author</th>
                <th>Publication Year</th>
            </tr>
        </thead>

        <tbody>
            <%-- Iterating through the records inside a scriptlet loop --%>
            <%
            for (int i=0; i < sciFiBooks.length; i++) {
            %>
                <tr>
                    <td><%= sciFiBooks[i][0] %></td>
                    <td><%= sciFiBooks[i][1] %></td>
                    <td><%= sciFiBooks[i][2]%></td>
                </tr>
                <%
                 }
                %>
           
        </tbody>
    </table>

    <%-- Field and Record Descriptions --%>
    <div class="field-legend">
        <p><strong>Field Descriptions:</strong></p>
        <ul>
            <li><strong>Book Title</strong>The published title of literary work. </li>
            <li><strong>Author:</strong> The creator/writer of the novel.</li>
            <li><strong>Publication Year:</strong> The initial year the book was published.</li>
        </ul>
        <p>Total Records Displayed: <%= sciFiBooks. length %></p>
    </div>
</div>





</body>
</html>