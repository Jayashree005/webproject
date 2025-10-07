<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Login - SmoothieMixr</title>
<link rel="stylesheet" href="style.css">
<style>
body {
background-image:url('https://static.vecteezy.com/system/resources/thumbnails/033/260/713/small/space-for-text-on-textured-background-surrounded-by-delicious-smoothies-from-top-view-background-image-ai-generated-photo.jpg');
font-family: Arial, sans-serif; background-repeat: no-repeat;
background-size: cover; background-position: center;
}
.divform { width: 450px;
margin: 100px auto; padding: 30px; background: white; border-radius: 15px;
box-shadow: 0px 4px 10px rgba(0,0,0,0.2); text-align: center;
}
h1 {
color: #e67e22;
}
input[type="text"], input[type="password"] { width: 90%;
padding: 10px; margin: 10px 0; border: 1px solid #ccc; border-radius: 8px;
}
button { width: 95%;
padding: 12px; border: none; background: #e67e22; color: white;
font-size: 16px; font-weight: bold;
 
border-radius: 8px; cursor: pointer;
}
button:hover { background: #d35400;
}
.link {
margin-top: 15px; display: block;
}
</style>
</head>
<body>
<div class="divform">
<form action="LoginServlet" method="post">
<h1>Welcome to SmoothieMixr</h1>
<input type="text" name="username" placeholder="Enter Username" required><br>
<input type="password" name="password" placeholder="Enter Password" required><br>
<button type="submit">Login</button>
<a class="link" href="signup.jsp">Don't have an account? Sign Up</a>
</form>
</div>
</body>
</html>

