<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Search Results | Call Management System</title>

<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600&family=DM+Sans:wght@400;500;600&display=swap" rel="stylesheet">

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
}

body{
font-family:'DM Sans',sans-serif;
background:#0D1B2A;
color:#E8EFF7;
padding:30px;
}

/* Container */

.container{
max-width:1200px;
margin:0 auto;
}

/* Header */

h1{
font-family:'Playfair Display',serif;
font-size:35px;
margin-bottom:10px;
color:#E8EFF7;
}

.subtitle{
color:#9CA3AF;
margin-bottom:30px;
font-size:14px;
}

/* Results Table */

table{
width:100%;
border-collapse:collapse;
background:#162235;
border-radius:8px;
overflow:hidden;
box-shadow:0 4px 12px rgba(0,0,0,0.3);
margin-bottom:30px;
}

th{
background:#1D2B3D;
padding:16px;
text-align:left;
color:#00C9A7;
font-weight:600;
text-transform:uppercase;
font-size:12px;
letter-spacing:0.5px;
}

td{
padding:14px 16px;
border-bottom:1px solid #253549;
color:#E8EFF7;
}

tr:last-child td{
border-bottom:none;
}

tr:hover{
background:#1D2B3D;
}

/* No results message */

.no-results{
background:#162235;
padding:40px 30px;
border-radius:8px;
text-align:center;
color:#FF6B6B;
font-weight:600;
}

/* Success/Error messages */

.message{
padding:16px;
border-radius:8px;
margin-bottom:20px;
font-weight:600;
}

.success{
background:#1D4B3D;
border-left:4px solid #00C9A7;
color:#00C9A7;
}

.error{
background:#4B1D1D;
border-left:4px solid #FF6B6B;
color:#FF6B6B;
}

/* Back link */

.back-link{
display:inline-block;
padding:12px 24px;
background:#00C9A7;
color:#0D1B2A;
text-decoration:none;
border-radius:8px;
font-weight:600;
transition:0.25s;
}

.back-link:hover{
background:#00A88D;
transform:translateY(-2px);
box-shadow:0 6px 18px rgba(0,201,167,0.35);
}

</style>
</head>
<body>

<div class="container">

<h1>Search <span style="color:#00C9A7;">Results</span></h1>
<p class="subtitle">Here are all the contacts matching your search</p>

<%
    ArrayList<String[]> contacts =
        (ArrayList<String[]>) request.getAttribute("contacts");

    if (contacts == null || contacts.isEmpty()) {
%>
    <div class="message error">
        ❌ No contact found matching your search.
    </div>
<%
    } else {
%>
    <table>
        <thead>
            <tr>
                <th>Name</th>
                <th>Phone</th>
                <th>Email</th>
                <th>Address</th>
                <th>Notes</th>
            </tr>
        </thead>
        <tbody>
            <%
                for (String[] c : contacts) {
            %>
            <tr>
                <td><%= c[0] %></td>
                <td><%= c[1] %></td>
                <td><%= c[2] %></td>
                <td><%= c[3] %></td>
                <td><%= c[4] %></td>
            </tr>
            <% } %>
        </tbody>
    </table>
<%
    }
%>

<a href="/contact_management_system/userDashboard" class="back-link">⬅ Back to Dashboard</a>

</div>

</body>
</html>
