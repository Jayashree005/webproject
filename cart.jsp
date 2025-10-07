<%@ page language="java" import="java.util.*" %>
<%

class Item { String name; int calories; int price;
Item(String n, int c, int p) { name=n; calories=c; price=p; }
}

ArrayList<Item> cart = (ArrayList<Item>) session.getAttribute("cart");
if (cart == null) {
cart = new ArrayList<Item>(); session.setAttribute("cart", cart);
}
String itemName = request.getParameter("item"); String calStr = request.getParameter("calories"); String priceStr = request.getParameter("price");

if (itemName != null && calStr != null && priceStr != null) {
int cal = Integer.parseInt(calStr);
int price = Integer.parseInt(priceStr); cart.add(new Item(itemName, cal, price));
}
String remove = request.getParameter("remove");
if (remove != null) {
for (Iterator<Item> it = cart.iterator(); it.hasNext();) { Item i = it.next();
if (i.name.equals(remove)) { it.remove();
break;
}
}
}
%>
<!DOCTYPE html>
<html>
<head>
<title>My Cart - Smoothie</title>
<link rel="stylesheet" href="style.css">
</head>
 
<body>
<h2 style="text-align:center;background-color:lightgreen;padding:10px;">Your Smoothie Cart</h2>
<br>

<%
if (cart.isEmpty()) {
%>
<h3 style="text-align:center;color:gray;">Your cart is empty!</h3>
<center><a href="page2.jsp"><button style="background-color:burlywood;">Go back & Add Items</button></a></center>
<%
} else {
int totalCalories = 0, totalPrice = 0;
%>
<table border="1" align="center" cellpadding="10" style="border-collapse:collapse;">
<tr style="background-color:lightyellow;">
<th>Item Name</th>
<th>Calories</th>
<th>Price </th>
<th>Action</th>
</tr>
<%
for (Item i : cart) { totalCalories += i.calories; totalPrice += i.price;
%>
<tr>
<td><%= i.name %></td>
<td><%= i.calories %></td>
<td><%= i.price %></td>
<td>
<a href="cart.jsp?remove=<%= i.name %>">
<button style="background-color:red;color:white;">Remove</button>
</a>
</td>
</tr>
<%
}
%>
<tr style="font-weight:bold;background-color:lightgreen;">
<td>Total</td>
<td><%= totalCalories %> Calories</td>
<td><%= totalPrice %></td>
<td></td>
</tr>
</table>
<br>
<center>
	<a href="checkout.jsp"><button style="background-color:burlywood;font- size:medium;">Proceed to Checkout </button></a>
	</center>
<%
}
%>
 
</body>
</html>
