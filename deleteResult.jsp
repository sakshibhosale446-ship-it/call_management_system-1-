<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Delete Result | Call Management System</title>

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
display:flex;
align-items:center;
justify-content:center;
height:100vh;
}

/* Container */

.container{
background:#162235;
padding:50px 60px;
border-radius:14px;
box-shadow:0 15px 45px rgba(0,0,0,0.4);
max-width:500px;
text-align:center;
}

h1{
font-family:'Playfair Display',serif;
font-size:32px;
margin-bottom:30px;
color:#E8EFF7;
}

h1 span{
color:#00C9A7;
}

/* Message */

.message{
padding:20px;
border-radius:8px;
margin-bottom:30px;
font-weight:600;
font-size:16px;
line-height:1.6;
}

.success{
background:rgba(0,201,167,0.1);
border-left:4px solid #00C9A7;
color:#00C9A7;
}

.error{
background:rgba(255,107,107,0.1);
border-left:4px solid #FF6B6B;
color:#FF6B6B;
}

/* Back link */

.back-link{
display:inline-block;
padding:14px 32px;
background:#00C9A7;
color:#0D1B2A;
text-decoration:none;
border-radius:8px;
font-weight:700;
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

<h1>Delete <span>Contact</span></h1>

<%
    Integer rows = (Integer) request.getAttribute("rows");

    if (rows != null && rows > 0) {
%>
    <div class="message success">
        ✅ Contact deleted successfully!
    </div>
<%
    } else {
%>
    <div class="message error">
        ❌ No contact found with this name.
    </div>
<%
    }
%>

<a href="/contact_management_system/userDashboard" class="back-link">⬅ Back to Dashboard</a>

</div>

</body>
</html>
