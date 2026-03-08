<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Admin Dashboard | Call Management System</title>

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

/* Top Navbar */

.navbar{
background:#162235;
padding:20px 30px;
display:flex;
justify-content:space-between;
align-items:center;
border-bottom:1px solid rgba(255,255,255,0.05);
border-radius:8px;
margin-bottom:30px;
box-shadow:0 4px 12px rgba(0,0,0,0.3);
}

.navbar h1{
font-family:'Playfair Display',serif;
font-size:28px;
margin:0;
}

.navbar h1 span{
color:#00C9A7;
}

.logout-btn{
background:#FF6B6B;
color:white;
padding:10px 20px;
border:none;
border-radius:6px;
cursor:pointer;
font-weight:600;
text-decoration:none;
transition:0.25s;
}

.logout-btn:hover{
background:#E63946;
transform:translateY(-2px);
}

/* Container */

.container{
max-width:1400px;
margin:0 auto;
}

/* Stats section */

.stats{
display:grid;
grid-template-columns:repeat(auto-fit,minmax(280px,1fr));
gap:20px;
margin-bottom:40px;
}

.card{
background:#162235;
padding:30px;
border-radius:12px;
box-shadow:0 4px 12px rgba(0,0,0,0.3);
text-align:center;
border-left:4px solid #00C9A7;
}

.card h3{
color:#9CA3AF;
font-size:14px;
text-transform:uppercase;
letter-spacing:0.5px;
margin-bottom:15px;
font-weight:600;
}

.card p{
font-size:48px;
font-weight:700;
color:#00C9A7;
}

/* Section title */

h2{
font-family:'Playfair Display',serif;
font-size:28px;
margin-bottom:25px;
color:#E8EFF7;
}

/* Table */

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

/* Links in table */

table a{
color:#00C9A7;
text-decoration:none;
font-weight:600;
transition:0.2s;
}

table a:hover{
color:#00E5BB;
text-decoration:underline;
}

</style>
</head>

<body>

<!-- Navbar -->

<div class="navbar">
<h1>Call<span>Flow</span> Admin</h1>
<a href="/contact_management_system/logout" class="logout-btn">Logout</a>
</div>

<!-- Main Container -->

<div class="container">

<!-- Statistics Cards -->

<div class="stats">
<div class="card">
<h3>Total Users</h3>
<p><%= request.getAttribute("totalUsers") %></p>
</div>

<div class="card">
<h3>Total Contacts</h3>
<p><%= request.getAttribute("totalContacts") %></p>
</div>
</div>

<!-- Users Table -->

<h2>User Contacts <span style="color:#00C9A7;">Overview</span></h2>

<table>
<thead>
<tr>
<th>Username</th>
<th>Total Contacts</th>
</tr>
</thead>
<tbody>

<%
    ArrayList<String[]> list =
        (ArrayList<String[]>) request.getAttribute("contactsPerUser");

    for (String[] row : list) {
%>
<tr>
<td>
<a href="/contact_management_system/adminViewContacts?username=<%= row[0] %>">
<%= row[0] %>
</a>
</td>
<td><%= row[1] %> contacts</td>
</tr>
<% } %>

</tbody>
</table>

</div>

</body>
</html>
