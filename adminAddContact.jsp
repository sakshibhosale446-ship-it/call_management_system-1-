<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Add Contact | Call Management System</title>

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
display:flex;
align-items:center;
justify-content:center;
height:100vh;
}

/* Main container */

.container{
display:flex;
width:900px;
border-radius:14px;
overflow:hidden;
box-shadow:0 15px 45px rgba(0,0,0,0.4);
}

/* Left panel */

.left-panel{
background:#162235;
padding:55px;
width:45%;
display:flex;
flex-direction:column;
justify-content:center;
color:#E8EFF7;
}

.left-panel h1{
font-family:'Playfair Display',serif;
font-size:34px;
margin-bottom:18px;
}

.left-panel span{
color:#00C9A7;
}

.left-panel p{
color:#9CA3AF;
font-size:14px;
line-height:1.7;
}

/* Right panel */

.right-panel{
background:#F8F6F2;
padding:45px;
flex:1;
overflow-y:auto;
max-height:90vh;
}

/* Titles */

.form-title{
font-family:'Playfair Display',serif;
font-size:30px;
color:#0D1B2A;
margin-bottom:6px;
}

.form-sub{
color:#6B7280;
font-size:14px;
margin-bottom:30px;
}

/* Fields */

.field{
margin-bottom:18px;
}

label{
font-size:12px;
color:#374151;
display:block;
margin-bottom:6px;
text-transform:uppercase;
letter-spacing:0.5px;
font-weight:600;
}

/* Inputs */

input,textarea,select{
width:100%;
padding:12px;
border-radius:8px;
border:1px solid #D1D5DB;
background:white;
font-size:14px;
outline:none;
transition:0.2s;
font-family:'DM Sans',sans-serif;
}

input:focus,textarea:focus,select:focus{
border-color:#00C9A7;
box-shadow:0 0 0 3px rgba(0,201,167,0.15);
}

textarea{
resize:vertical;
min-height:80px;
}

/* Button */

button{
width:100%;
padding:14px;
background:#00C9A7;
border:none;
border-radius:8px;
color:#0D1B2A;
font-weight:700;
cursor:pointer;
margin-top:12px;
transition:0.25s;
}

button:hover{
background:#00A88D;
transform:translateY(-1px);
box-shadow:0 6px 18px rgba(0,201,167,0.35);
}

/* Footer note */

.note{
margin-top:20px;
font-size:13px;
color:#6B7280;
text-align:center;
}

.note a{
color:#00C9A7;
text-decoration:none;
font-weight:600;
}

.note a:hover{
text-decoration:underline;
}

</style>
</head>

<body>

<div class="container">

<!-- Left branding -->

<div class="left-panel">

<h1>Call<span>Flow</span></h1>

<p>
A smart contact management platform designed to help you 
efficiently manage and organize all your important contacts 
in one place. Add, update, and delete contacts with ease.
</p>

</div>


<!-- Add Contact Form -->

<div class="right-panel">

<h2 class="form-title">Add New Contact</h2>
<p class="form-sub">Fill in the details to add a new contact</p>

<form action="/contact_management_system/adminAddContact" method="post">

<!-- Hidden Fields -->
<input type="hidden" name="userId" value="<%= request.getParameter("userId") %>">
<input type="hidden" name="username" value="<%= request.getParameter("username") %>">

<div class="field">
<label>Full Name</label>
<input type="text" name="name" placeholder="Enter full name" required>
</div>

<div class="field">
<label>Phone Number</label>
<input 
type="tel"
name="phone"
placeholder="Enter phone number"
required>
</div>

<div class="field">
<label>Email Address</label>
<input type="email" name="email" placeholder="example@email.com" required>
</div>

<div class="field">
<label>Address</label>
<textarea name="address" placeholder="Enter address"></textarea>
</div>

<div class="field">
<label>Date of Birth</label>
<input type="date" name="dob">
</div>

<div class="field">
<label>Notes</label>
<textarea name="notes" placeholder="Additional notes"></textarea>
</div>

<button type="submit">Save Contact</button>

</form>

<div class="note">
<a href="/contact_management_system/adminViewContacts?username=<%= request.getParameter("username") %>">⬅ Back to Contacts</a>
</div>

</div>

</div>

</body>
</html>
