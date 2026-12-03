
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Amazon | Online Shopping</title>

<link rel="stylesheet"
      href="${pageContext.request.contextPath}/style.css">

</head>

<body>

<!-- HEADER SECTION -->

<header class="header">

    <a href="${pageContext.request.contextPath}/">
        <img
            src="https://upload.wikimedia.org/wikipedia/commons/9/90/Amazon.com_Logo.png"
            alt="Amazon Logo"
            class="amazon-logo">
    </a>

    <!-- Search Box -->

    <div class="search-box">

        <select>
            <option>All</option>
            <option>Electronics</option>
            <option>Fashion</option>
            <option>Home</option>
        </select>

        <input type="text"
               placeholder="Search for products, brands and more...">

        <button class="search-btn">🔍</button>

    </div>

    <!-- Header Links -->

    <div class="header-links">

        <a href="${pageContext.request.contextPath}/login">
            Login
        </a>

        <a href="${pageContext.request.contextPath}/register">
            Register
        </a>

        <a href="${pageContext.request.contextPath}/profile">
            👤 Profile
        </a>

        <a href="${pageContext.request.contextPath}/products">
            🛒 Products
        </a>

    </div>

</header>


<!-- NAVIGATION BAR -->

<nav class="navbar">

    <a href="${pageContext.request.contextPath}/">Home</a>

    <a href="${pageContext.request.contextPath}/products">
        All Products
    </a>

    <a href="${pageContext.request.contextPath}/products">
        Electronics
    </a>

    <a href="${pageContext.request.contextPath}/products">
        Fashion
    </a>

    <a href="${pageContext.request.contextPath}/products">
        Home & Kitchen
    </a>

</nav>


<!-- HERO SECTION -->

<section class="hero">

    <div class="hero-content">

        <h1>Welcome to Amazon Shopping!</h1>

        <h2>
            Discover amazing deals on Electronics,
            Fashion, Home & More!
        </h2>

        <p>
            Shop your favourite products at the best prices.
            Enjoy a simple and convenient shopping experience.
        </p>

        <a href="${pageContext.request.contextPath}/products"
           class="shop-btn">
            Shop Now →
        </a>

    </div>

    <div class="hero-image">
        <div class="shopping-bag">🛍️</div>
    </div>

</section>


<!-- CATEGORY SECTION -->

<section class="category-section">

    <h2>Shop By Category</h2>

    <div class="category-container">

        <a href="${pageContext.request.contextPath}/products"
           class="category-card">
            <span>📱</span>
            <h3>Mobiles</h3>
        </a>

        <a href="${pageContext.request.contextPath}/products"
           class="category-card">
            <span>💻</span>
            <h3>Laptops</h3>
        </a>

        <a href="${pageContext.request.contextPath}/products"
           class="category-card">
            <span>👟</span>
            <h3>Footwear</h3>
        </a>

        <a href="${pageContext.request.contextPath}/products"
           class="category-card">
            <span>⌚</span>
            <h3>Accessories</h3>
        </a>

    </div>

</section>


<!-- FEATURED SECTION -->

<section class="featured-section">

    <h2>Explore Our Products</h2>

    <p>
        Find everything you need in one place.
    </p>

    <a href="${pageContext.request.contextPath}/products"
       class="explore-btn">
        View All Products
    </a>

</section>


<!-- FOOTER SECTION -->

<footer class="footer">

    <div class="footer-logo">Amazon</div>

    <div class="footer-links">

        <a href="${pageContext.request.contextPath}/">
            Home
        </a>

        <a href="${pageContext.request.contextPath}/products">
            Products
        </a>

        <a href="${pageContext.request.contextPath}/profile">
            My Profile
        </a>

        <a href="${pageContext.request.contextPath}/login">
            Login
        </a>

    </div>

    <div class="copyright">
        © 2026 Amazon | Online Shopping Application
    </div>

</footer>

</body>
</html>
