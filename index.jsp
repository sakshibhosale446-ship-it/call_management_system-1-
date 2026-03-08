<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Call Management System — Dashboard</title>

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
height:100vh;
display:flex;
flex-direction:column;
}

/* Top Navbar */

.navbar{
background:#162235;
padding:15px 30px;
display:flex;
justify-content:space-between;
align-items:center;
border-bottom:1px solid rgba(255,255,255,0.05);
}

.logo{
font-family:'Playfair Display',serif;
font-size:24px;
}

.logo span{
color:#00C9A7;
}

.nav-actions button{
margin-left:10px;
padding:8px 16px;
border:none;
border-radius:6px;
background:#00C9A7;
color:#0D1B2A;
font-weight:600;
cursor:pointer;
}

.nav-actions button:hover{
background:#00A88D;
}

/* Main layout */

.main{
flex:1;
display:flex;
}

/* Contacts sidebar */

.sidebar{
width:280px;
background:#162235;
padding:20px;
border-right:1px solid rgba(255,255,255,0.05);
overflow-y:auto;
}

.sidebar h3{
margin-bottom:15px;
font-size:16px;
}

.contact{
background:#1D2B3D;
padding:10px;
margin-bottom:8px;
border-radius:6px;
cursor:pointer;
}

.contact:hover{
background:#253549;
}

/* Center panel */

.center{
flex:1;
display:flex;
justify-content:center;
align-items:center;
}

/* Dial pad */

.dialpad{
background:#F8F6F2;
padding:30px;
border-radius:12px;
width:280px;
text-align:center;
color:#0D1B2A;
}

.display{
width:100%;
padding:10px;
margin-bottom:15px;
border:1px solid #ccc;
border-radius:6px;
font-size:18px;
text-align:center;
}

.keys{
display:grid;
grid-template-columns:repeat(3,1fr);
gap:10px;
}

.key{
padding:15px;
background:#00C9A7;
color:#0D1B2A;
border-radius:8px;
font-weight:600;
cursor:pointer;
}

.key:hover{
background:#00A88D;
}

.call-btn{
margin-top:15px;
width:100%;
padding:12px;
background:#0D1B2A;
color:white;
border:none;
border-radius:8px;
cursor:pointer;
}

.call-btn:hover{
background:#162235;
}

</style>
</head>

<body>

<!-- Navbar -->

<div class="navbar">

<div class="logo">Call<span>Flow</span></div>

<div class="nav-actions">
<button onclick="location.href='/contact_management_system/addcontact.html'">Add Contact</button>
<button onclick="location.href='/contact_management_system/updateContact.html'">Update</button>
<button onclick="location.href='/contact_management_system/deleteContact.html'">Delete</button>
<button onclick="location.href='/contact_management_system/logout'">Logout</button>
</div>

</div>


<!-- Main layout -->

<div class="main">

<!-- Contacts list -->

<div class="sidebar">

<h3>Your Contacts</h3>

<%
List<String> contacts = (List<String>) request.getAttribute("contacts");

if(contacts != null){
    for(String name : contacts){
%>

<div class="contact"><%= name %></div>

<%
    }
}
%>
</div>


<!-- Dial pad -->

<div class="center">

<div class="dialpad">

<input class="display" id="numberDisplay" placeholder="Enter number">

<div class="keys">

<div class="key" onclick="press('1')">1</div>
<div class="key" onclick="press('2')">2</div>
<div class="key" onclick="press('3')">3</div>

<div class="key" onclick="press('4')">4</div>
<div class="key" onclick="press('5')">5</div>
<div class="key" onclick="press('6')">6</div>

<div class="key" onclick="press('7')">7</div>
<div class="key" onclick="press('8')">8</div>
<div class="key" onclick="press('9')">9</div>

<div class="key">*</div>
<div class="key" onclick="press('0')">0</div>
<div class="key">#</div>

</div>

<button class="call-btn">Call</button>

</div>

</div>

</div>

<script>

function press(num){
document.getElementById("numberDisplay").value += num;
}

</script>

</body>
</html>