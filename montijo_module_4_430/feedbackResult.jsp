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
      JAVA BEAN INSTANTIATION AND PROPERTY POPULATION:
      Instantiates the bean from the montijo_module_4_430 package and automatically maps request parameters.
    --%>
    <jsp:useBean id="feedbackData" class="montijo_module_4_430.FeedbackBean" scope="request" />
    <jsp:setProperty name="feedbackData" property="*" />

    <!-- Overall Data & Record Description Section -->
    <h1>Restaurant Experience Feedback Summary</h1>
    
    <div class="description-box">
        <h3>Record Description</h3>
        <p><strong>Overall Data Description:</strong> This report displays customer satisfaction metrics and qualitative comments captured via the online customer feedback portal. Data is encapsulated inside a reusable JavaBean and rendered dynamically via JSP.</p>
    </div>

    <h2>Submitted Data Table</h2>
    <p>Below is the detailed breakdown of the entry points submitted by the user, including field definitions and recorded values:</p>

    <!-- HTML Table Format for Data Display using JavaBean property getters -->
    <table>
        <tr>
            <th>Field Name</th>
            <th>Field & Record Description</th>
            <th>User Input Value</th>
        </tr>
        <tr>
            <td><strong>Customer Name</strong></td>
            <td>Identifies the individual submitting the feedback record.</td>
            <td><%= feedbackData.getCustomerName() %></td>
        </tr>
        <tr>
            <td><strong>Customer Email</strong></td>
            <td>Contact email address utilized for record-keeping and follow-ups.</td>
            <td><%= feedbackData.getCustomerEmail() %></td>
        </tr>
        <tr>
            <td><strong>Favorite Menu Item</strong></td>
            <td>Categorizes the customer's preferred menu or bakery selection.</td>
            <td><%= feedbackData.getFavoriteItem() %></td>
        </tr>
        <tr>
            <td><strong>Satisfaction Rating</strong></td>
            <td>Quantitative metric reflecting overall experience quality (1 to 5 scale).</td>
            <td><%= feedbackData.getSatisfactionRating() %></td>
        </tr>
        <tr>
            <td><strong>Comments & Feedback</strong></td>
            <td>Qualitative text block providing specific narrative feedback.</td>
            <td><%= feedbackData.getComments() %></td>
        </tr>
    </table>

    <br><br>
    <p><a href="feedbackForm.html">&larr; Return to Feedback Form</a></p>

</body>
</html>