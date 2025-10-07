<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Sign Up - SmoothieMixr</title>
<style>
body {
font-family: Arial, sans-serif;
background-image:url('https://plus.unsplash.com/premium_photo-1663850873201- de1c8c3d60ae?w=600&auto=format&fit=crop&q=60&ixlib=rb- 4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTN8fGZydWl0JTIwYmFja2dyb3VuZHxlbnwwfHwwf Hx8MA%3D%3D');
background-repeat: no-repeat; background-size: cover; background-position: center;
}
.divform { width: 450px;
margin: 100px auto; padding: 30px; background: white; border-radius: 15px;
box-shadow: 0px 4px 10px rgba(0,0,0,0.2); text-align: center;
}
h1 { color: #27ae60; }
input[type="text"], input[type="password"], input[type="email"] { width: 90%; padding: 10px; margin: 10px 0;
border: 1px solid #ccc; border-radius: 8px;
}
button {
width: 95%; padding: 12px; border: none; background: #27ae60; color: white;
font-size: 16px; font-weight: bold; border-radius: 8px; cursor: pointer;
}
button:hover { background: #219150; }
.link { margin-top: 15px; display: block; }
</style>

<script>
let usernameValid = false; let emailValid = false;
let passwordValid = false;
 
function validateSignup() {
let username = document.forms["signupForm"]["username"].value.trim(); let email = document.forms["signupForm"]["email"].value.trim();
let password = document.forms["signupForm"]["password"].value.trim();
if (username.length < 3) {
alert("Username must be at least 3 characters long."); return false;
}
let emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/; if (!emailPattern.test(email)) {
alert("Please enter a valid email address."); return false;
}
if (password.length < 6) {
alert("Password must be at least 6 characters long."); return false;
}
return true;
}

function checkAvailability(field) {
let value = document.forms["signupForm"][field].value.trim();

if (value === "") {
document.getElementById(field + "Msg").innerHTML = field + " required"; setValid(field, false);
return;
}

let xhr = new XMLHttpRequest(); xhr.open("POST", "CheckAvailabilityServlet", true);
xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded"); xhr.onreadystatechange = function () {
if (xhr.readyState === 4 && xhr.status === 200) { let response = xhr.responseText.toLowerCase();
let msgSpan = document.getElementById(field + "Msg");

if (response.includes("available")) { msgSpan.style.color = "green";
msgSpan.innerHTML = field.charAt(0).toUpperCase() + field.slice(1) + " available"; setValid(field, true);
} else {
msgSpan.style.color = "red";
msgSpan.innerHTML = field.charAt(0).toUpperCase() + field.slice(1) + " already taken"; setValid(field, false);
}
}
};
xhr.send("field=" + field + "&value=" + encodeURIComponent(value));
}

function setValid(field, status) {
 
if (field === "username") { usernameValid = status;
} else if (field === "email") { emailValid = status;
}
updateButtonState();
}

document.addEventListener("input", function(e) { if (e.target.name === "password") {
let pwd = e.target.value;
let msgSpan = document.getElementById("passwordMsg");

if (pwd.length < 6) { msgSpan.style.color = "red";
msgSpan.innerHTML = "Password must be at least 6 characters"; passwordValid = false;
} else { msgSpan.innerHTML = ""; passwordValid = true;
}
updateButtonState();
}
});

function updateButtonState() {
let btn = document.getElementById("signupBtn");
if (usernameValid && emailValid && passwordValid) { btn.disabled = false;
} else {
btn.disabled = true;
}
}
</script>

</head>
<body>
<div class="divform">
<form name="signupForm" action="SignupServlet" method="post" onsubmit="return validateSignup()">
<h1>Create Account</h1>

<input type="text" name="username" placeholder="Choose Username"
onblur="checkAvailability('username')">
<span id="usernameMsg" style="color:red;font-size:12px;"></span><br>

<input type="email" name="email" placeholder="Enter Email"
onblur="checkAvailability('email')">
<span id="emailMsg" style="color:red;font-size:12px;"></span><br>
<input type="password" name="password" placeholder="Choose Password"><br>

<button type="submit" id="signupBtn" disabled>Sign Up</button>

<a class="link" href="index.jsp">Already have an account? Login</a>
 
</form>
</div>
</body>
</html>