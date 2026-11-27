<!--Processes the data using Java Scriplet and displays it inside an HTML table along with titles, record descriptions, and field explanations. -->
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Feedback Submission Results</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 30px; }
        table { border-collapse: collapse; width: 85%; margin-top: 15px; }
        th, td { border: 1px solid #444; padding: 10px; text-align: left; }
        th { background-color: #f4f4f4; }
        .description-box { background-color: #f9f9f9; padding: 10px; border-left: 4px solid #0056b3; margin-bottom: 20px; width: 83%; }
    </style>
</head>
<body>

    <%-- 
      JAVA SCRIPTLET BLOCK: Retrieve request parameters
    --%>
    <%
        // Retrieve submitted parameters from the HTML form
        String customerName = request.getParameter("customerName");
        String customerEmail = request.getParameter("customerEmail");
        String favoriteItem = request.getParameter("favoriteItem");
        String satisfactionRating = request.getParameter("satisfactionRating");
        String comments = request.getParameter("comments");
        
        // Basic null/empty safety check for textareas and inputs
        if (customerName == null) customerName = "N/A";
        if (customerEmail == null) customerEmail = "N/A";
        if (favoriteItem == null) customerName = "N/A";
        if (satisfactionRating == null) satisfactionRating = "N/A";
        if (comments == null || comments.trim().isEmpty()) {
            comments = "No additional comments provided.";
        }
    %>

    <!-- Overall Data & Record Description Section -->
    <h1>Restaurant Experience Feedback Summary</h1>
    
    <div class="description-box">
        <h3>Record Description</h3>
        <p><strong>Overall Data Description:</strong> This report displays customer satisfaction metrics and qualitative comments captured via the online customer feedback portal. Data is processed dynamically via JSP server-side scriptlets.</p>
    </div>

    <h2>Submitted Data Table</h2>
    <p>Below is the detailed breakdown of the entry points submitted by the user, including field definitions and recorded values:</p>

    <!-- HTML Table Format for Data Display -->
    <table>
        <tr>
            <th>Field Name</th>
            <th>Field & Record Description</th>
            <th>User Input Value</th>
        </tr>
        <tr>
            <td><strong>Customer Name</strong></td>
            <td>Identifies the individual submitting the feedback record.</td>
            <td><%= customerName %></td>
        </tr>
        <tr>
            <td><strong>Customer Email</strong></td>
            <td>Contact email address utilized for record-keeping and follow-ups.</td>
            <td><%= customerEmail %></td>
        </tr>
        <tr>
            <td><strong>Favorite Menu Item</strong></td>
            <td>Categorizes the customer's preferred menu or bakery selection.</td>
            <td><%= favoriteItem %></td>
        </tr>
        <tr>
            <td><strong>Satisfaction Rating</strong></td>
            <td>Quantitative metric reflecting overall experience quality (1 to 5 scale).</td>
            <td><%= satisfactionRating %></td>
        </tr>
        <tr>
            <td><strong>Comments & Feedback</strong></td>
            <td>Qualitative text block providing specific narrative feedback.</td>
            <td><%= comments %></td>
        </tr>
    </table>

    <br><br>
    <p><a href="feedbackForm.html">&larr; Return to Feedback Form</a></p>

</body>
</html>