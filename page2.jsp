<%@ page language="java" %>
<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Smoothie!</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="custom">
        <h2 style="margin-left: 90%; color: red;">close</h2>
        <center>
            <h2 style="font-family: Cambria, Cochin, Georgia, Times, 'Times New Roman', serif;
            background-color: lightgoldenrodyellow; padding: 10px;">
            Customize your Smoothie
            </h2>
            <h3><a href="cart.jsp"><button style="background-color: burlywood;">Update & close </button></a></h3>
        </center>

        <h2 style="font-family: 'Franklin Gothic Medium', 'Arial Narrow', Arial, sans-serif; margin-left: 30px;">
            Extras - Varieties
        </h2>

        <!-- Ingredient 1 -->
        <div class="i1">
            <img src="pictures/i1.png" height="80px" width="85px">
            <h4>100% Cocoa</h4>
            <h4>1 serving</h4>
            <h4>12 calories</h4>
            <h4>
                <a href="cart.jsp?item=100%25%20Cocoa&calories=12&price=30">
                    <button style="background-color: burlywood;">ADD</button>
                </a>
            </h4>
        </div><br>

        <!-- Ingredient 2 -->
        <div class="i2">
            <img src="pictures/i2.png" height="80px" width="85px">
            <h4>Almonds</h4>
            <h4>1 serving</h4>
            <h4>102 calories</h4>
            <h4>
                <a href="cart.jsp?item=Almonds&calories=102&price=50">
                    <button style="background-color: burlywood;">ADD</button>
                </a>
            </h4>
        </div><br>

        <!-- Ingredient 3 -->
        <div class="i3">
            <img src="pictures/i3.png" height="80px" width="85px">
            <h4>Butter Pecan Ice Cream</h4>
            <h4>1 serving</h4>
            <h4>88 calories</h4>
            <h4>
                <a href="cart.jsp?item=Butter%20Pecan%20Ice%20Cream&calories=88&price=40">
                    <button style="background-color: burlywood;">ADD</button>
                </a>
            </h4>
        </div><br>

        <!-- Ingredient 4 -->
        <div class="i4">
            <img src="pictures/i4.png" height="80px" width="85px">
            <h4>Cold Brew Coffee</h4>
            <h4>1 serving</h4>
            <h4>120 calories</h4>
            <h4>
                <a href="cart.jsp?item=Cold%20Brew%20Coffee&calories=120&price=45">
                    <button style="background-color: burlywood;">ADD</button>
                </a>
            </h4>
        </div><br>

        <!-- Ingredient 5 -->
        <div class="i5">
            <img src="pictures/i5.png" height="80px" width="85px">
            <h4>Peanut Butter</h4>
            <h4>1 serving</h4>
            <h4>100 calories</h4>
            <h4>
                <a href="cart.jsp?item=Peanut%20Butter&calories=100&price=55">
                    <button style="background-color: burlywood;">ADD</button>
                </a>
            </h4>
        </div>

        <br><br>
        <h2 style="font-family: 'Franklin Gothic Medium', 'Arial Narrow', Arial, sans-serif; margin-left: 30px;">
            Smoothie Bowls - Varieties
        </h2>
        <br>

        <!-- Ingredient 6 -->
        <div class="i6">
            <img src="pictures/i6.png" height="80px" width="85px">
            <h4>Acai Base</h4>
            <h4>1 serving</h4>
            <h4>60 calories</h4>
            <h4>
                <a href="cart.jsp?item=Acai%20Base&calories=60&price=40">
                    <button style="background-color: burlywood;">ADD</button>
                </a>
            </h4>
        </div><br>

        <!-- Ingredient 7 -->
        <div class="i7">
            <img src="pictures/i7.png" height="80px" width="85px">
            <h4>Coconut Sorbet</h4>
            <h4>1 serving</h4>
            <h4>108 calories</h4>
            <h4>
                <a href="cart.jsp?item=Coconut%20Sorbet&calories=108&price=60">
                    <button style="background-color: burlywood;">ADD</button>
                </a>
            </h4>
        </div><br>

        <!-- Ingredient 8 -->
        <div class="i8">
            <img src="pictures/i8.png" height="80px" width="85px">
            <h4>Honey</h4>
            <h4>1 serving</h4>
            <h4>58 calories</h4>
            <h4>
                <a href="cart.jsp?item=Honey&calories=58&price=25">
                    <button style="background-color: burlywood;">ADD</button>
                </a>
            </h4>
        </div><br>

        <!-- Ingredient 9 -->
        <div class="i9">
            <img src="pictures/i9.png" height="80px" width="85px">
            <h4>Coconut</h4>
            <h4>1 serving</h4>
            <h4>39 calories</h4>
            <h4>
                <a href="cart.jsp?item=Coconut&calories=39&price=35">
                    <button style="background-color: burlywood;">ADD</button>
                </a>
            </h4>
        </div><br>

        <!-- Ingredient 10 -->
        <div class="i10">
            <img src="pictures/i10.png" height="80px" width="85px">
            <h4>Whole Blueberries</h4>
            <h4>1 serving</h4>
            <h4>90 calories</h4>
            <h4>
                <a href="cart.jsp?item=Whole%20Blueberries&calories=90&price=50">
                    <button style="background-color: burlywood;">ADD</button>
                </a>
            </h4>
        </div><br>

        <center>
            <a href="cart.jsp">
                <button style="background-color: burlywood; font-size: medium;">Update & close </button>
            </a>
        </center>
    </div>
</body>
</html>
