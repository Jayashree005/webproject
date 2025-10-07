<%@ page language="java" %>
<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>

<head>
    <title>
        smoothie!
    </title>
    <link rel="stylesheet" href="style.css">
</head>
<style>
    nav {
        background-color: chocolate;
        color: antiquewhite;
        padding: 40px;
    }
    ul,li,h1 {
        display: inline;
    }
    ul {
        margin-left: 50%;
    }
    li {
        margin-left: 5%;
    }
    .quote {
        background-color: burlywood;
        color: antiquewhite;
        padding: 50px;
    }
</style>

<body>
    <br>
    <nav>
        <h1>SmoothieMixr !!</h1>
        <ul>
            <li>
                <h1>pick !</h1>
            </li>
            <li>
                <h1>blend !</h1>
            </li>
            <li>
                <h1>sip !</h1>
            </li>
        </ul>
    </nav>
    <div class="quote">
        <h2>Cheers to healthy and tasty smoothie adventures ! Every sip tells a story.Sippin' on sunshine and
            smoothies.Savoring the goodness, one sip at a time.</h2>
    </div>
    <div id="container">

        <img src="pictures/img1.jpg">
        <img src="pictures/img12.jpeg">
        <img src="pictures/i3.jpg">
    </div>
    <center>
        <div id="overtext">where flavour meets goodness</div>
    </center>
    <br><br><br><br>

    <div class="entry_container">

        <h1 style="color: black;">Enhancers and Extras</h1>

        <h3>With enhancers that give your body<br> the boost it needs and pairings that satisfy <br>the flavor you
            crave, every
            order is chance<br> to design and customize a smoothie that’s uniquely you.</h3>
        <img src="pictures/en1.jpg">
    </div>

    <div class="benefits">
        <br><br><br>
        <center>
            <h1 style="font-family: Arial, Helvetica, sans-serif;">CATEGORIES DESIGNED FOR YOU</h1>
            <h2 style="font-family: 'Franklin Gothic Medium', 'Arial Narrow', Arial, sans-serif;">Choose from a variety
                of enhancers and extras from these categories</h2>
        </center>
        <br><br><br>
        <div class="benefits_img">
            <img src="pictures/st1.svg">
            <img src="pictures/st2.svg">
            <img src="pictures/st3.svg">
            <img src="pictures/st4.svg">
        </div>
    </div>

    <br><br>
    <center>
        <h2
            style="font-family: 'Lucida Sans', 'Lucida Sans Regular', 'Lucida Grande', 'Lucida Sans Unicode', Geneva, Verdana, sans-serif;">
            Smoothies with a TWIST </h2>
    </center>

    <br><br>
    <div class="entry1">
        <div class="e1_text">
            <h2>SLIM BLEND</h2>
            <h2><b>ANGEL FOOD</b></h2>
            <h3>Add <b>Vanilla Frozen Yogurt + Whey Protein</b></h3>
            <p>A fitness-forward twist on the one that started it all, Strawberry and Banana</p>
            <h3
                style="font-family:'Trebuchet MS', 'Lucida Sans Unicode', 'Lucida Grande', 'Lucida Sans', Arial, sans-serif;">
                <a href="page2.jsp" class="link1">Customize now -></a> </h3>
        </div>
        <img src="pictures/en2.jpg">
    </div>

    <br><br><br>
    <div class="entry2">
        <img src="pictures/en3.jpg">
        <div class="e2_text">
            <h2>FITNESS BLEND</h2>
            <h2><b>THE HULK CHOCOLATE</b></h2>
            <h3>Add Peanut Butter or Banana + Muscle Builder</h3>
            <p>Works like a personal trainer. Tastes like the reward</p>
            <h3
                style="font-family:'Trebuchet MS', 'Lucida Sans Unicode', 'Lucida Grande', 'Lucida Sans', Arial, sans-serif;">
                <a href="page2.jsp" class="link1">Customize now -></a> </h3>

        </div>

    </div>

    <br><br><br>
    <div class="entry3">
        <div class="e3_text">
            <h2>WELLNESS BLEND</h2>
            <h2><b>VEGAN MANGO KALE</b></h2>
            <h3> Add Wild Blueberries + Super Grain</h3>
            <p>Like walking through a field with a fruit-filled basket</p>
            <h3
                style="font-family:'Trebuchet MS', 'Lucida Sans Unicode', 'Lucida Grande', 'Lucida Sans', Arial, sans-serif;">
                <a href="page2.jsp" class="link1">Customize now -></a> </h3>

        </div>
        <img src="pictures/en4.jpg">
    </div>

    <br><br><br>
    <div class="entry4">
        <img src="pictures/en5.jpg">
        <div class="e4_text">
            <h2>WELLNESS BLEND</h2>
            <h2>VEGAN PINEAPPLE SPINACH</h2>
            <h3>Add Raspberries + Pure Recharge</h3>
            <p>A refreshing rush of fruit flavor and natural energy</p>
            <h3
                style="font-family:'Trebuchet MS', 'Lucida Sans Unicode', 'Lucida Grande', 'Lucida Sans', Arial, sans-serif;">
                <a href="page2.jsp" class="link1">Customize now -></a> </h3>

        </div>

    </div>


    <br><br><br>
    <div class="entry5">
        <div class="e5_text">
            <h2>WELLNESS BLEND</h2>
            <h2><b>VEGAN NUTTY SUPER GRAIN</b></h2>
            <h3> Add Strawberries + Energy Boost</h3>
            <p>The classic combo of fruit & nut, rounded out with a hop in your step</p>
            <h3
                style="font-family:'Trebuchet MS', 'Lucida Sans Unicode', 'Lucida Grande', 'Lucida Sans', Arial, sans-serif;">
                <a href="page2.jsp" class="link1">Customize now -></a> </h3>

        </div>
        <img src="pictures/en6.jpg">
    </div>

    <br><br><br>
    <div class="entry6">
        <img src="pictures/en7.jpg">
        <div class="e6_text">
            <h2>FITNESS BLEND</h2>
            <h2>PEANUT POWER PLUS CHOCOLATE</h2>
            <h3>Add Peanut Butter or Strawberries + Energy Boost</h3>
            <p>The classic combo of fruit & nut, rounded out with a hop in your step</p>
            <h3
                style="font-family:'Trebuchet MS', 'Lucida Sans Unicode', 'Lucida Grande', 'Lucida Sans', Arial, sans-serif;">
                <a href="page2.jsp" class="link1">Customize now -></a> </h3>

        </div>
    </div>


    <center>
        <h2 style="font-family: Georgia, 'Times New Roman', Times, serif;">Explore all Enhancers</h2>
        <h4>See a complete list of Nutritional Enhancers with ingredients and nutrition info.</h4>
    </center>

    <div class="des">
        <img src="pictures/st5.svg">
        <div class="end">
            <h2>ABOUT</h2>
            <h3>
                <p>In the news | Blog | Parterships | Careers | FAQ | Contact Us | Sponsorships</p>
            </h3>
        </div>
        <div class="icons">
            <img src="pictures/icon1.jpeg">
            <img src="pictures/icon2.jpeg">
            <img src="pictures/icon3.jpeg">
            <img src="pictures/icon4.jpeg">
            <img src="pictures/icon5.jpeg">
        </div>
    </div>
</body>

</html>