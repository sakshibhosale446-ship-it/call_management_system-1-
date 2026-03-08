<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>User Contacts | Call Management System</title>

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
max-width:1200px;
margin:0 auto;
}

/* Header section */

.header{
display:flex;
justify-content:space-between;
align-items:center;
margin-bottom:30px;
}

.header h2{
font-family:'Playfair Display',serif;
font-size:28px;
color:#E8EFF7;
}

.header h2 span{
color:#00C9A7;
}

.add-btn{
background:#00C9A7;
color:#0D1B2A;
padding:12px 24px;
border:none;
border-radius:6px;
text-decoration:none;
font-weight:600;
cursor:pointer;
transition:0.25s;
display:inline-flex;
align-items:center;
gap:8px;
}

.add-btn:hover{
background:#00A88D;
transform:translateY(-2px);
box-shadow:0 6px 18px rgba(0,201,167,0.35);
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

/* Action links */

.actions{
display:flex;
gap:10px;
}

table a{
color:#00C9A7;
text-decoration:none;
font-weight:600;
transition:0.2s;
padding:6px 12px;
border-radius:4px;
}

table a:hover{
background:rgba(0,201,167,0.15);
text-decoration:underline;
}

/* Navigation */

.back-link{
display:inline-block;
padding:12px 24px;
background:#00C9A7;
color:#0D1B2A;
text-decoration:none;
border-radius:6px;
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

<!-- Navbar -->

<div class="navbar">
<h1>Call<span>Flow</span> Admin</h1>
<a href="/contact_management_system/logout" class="logout-btn">Logout</a>
</div>

<!-- Main Container -->

<div class="container">

<!-- Header with Add Button -->

<div class="header">
<h2>Contacts of <span><%= request.getAttribute("username") %></span></h2>
<a href="/contact_management_system/adminAddContact.jsp?userId=<%=request.getAttribute("userId")%>&username=<%= request.getAttribute("username") %>" class="add-btn">
➕ Add Contact
</a>
</div>

<!-- Contacts Table -->

<table>
<thead>
<tr>
<th>Name</th>
<th>Phone</th>
<th>Email</th>
<th>Action</th>
</tr>
</thead>
<tbody>

<%
ArrayList<String[]> list =
(ArrayList<String[]>)request.getAttribute("contacts");

for(String[] c : list){
%>
<tr>
<td><%=c[1]%></td>
<td><%=c[2]%></td>
<td><%=c[3]%></td>
<td>
<div class="actions">
<a href="/contact_management_system/adminEditContact?id=<%=c[0]%>&username=<%= request.getAttribute("username") %>">✏️ Edit</a>
<a href="/contact_management_system/adminDeleteContact?id=<%=c[0]%>&username=<%= request.getAttribute("username") %>">🗑️ Delete</a>
</div>
</td>
</tr>
<% } %>

</tbody>
</table>

<!-- Back Button -->

<a href="/contact_management_system/adminDashboard" class="back-link">⬅ Back to Dashboard</a>

</div>

</body>
</html>
