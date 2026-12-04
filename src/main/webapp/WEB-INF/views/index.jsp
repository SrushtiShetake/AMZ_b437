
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

	<form action="${pageContext.request.contextPath}/products"
	      method="get"
	      class="search-box">

	    <select name="category">
	        <option value="">All</option>
	        <option value="Mobiles">Mobiles</option>
	        <option value="Laptops">Laptops</option>
	        <option value="Footwear">Footwear</option>
	        <option value="Accessories">Accessories</option>
	    </select>

	    <input type="text"
	           name="keyword"
	           placeholder="Search for products, brands and more...">

	    <button type="submit" class="search-btn">🔍</button>

	</form>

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

		<a href="${pageContext.request.contextPath}/cart">
		    🛒 Cart
		</a>

    </div>

</header>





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

<!-- CATEGORY SECTION -->

<section class="category-section">

    <h2>Shop By Category</h2>

    <div class="category-container">

        <!-- Mobiles -->

        <a href="${pageContext.request.contextPath}/products?category=Mobiles"
           class="category-card">

            <img src="https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=300"
                 alt="Mobiles">

            <h3>Mobiles</h3>

        </a>


        <!-- Laptops -->

        <a href="${pageContext.request.contextPath}/products?category=Laptops"
           class="category-card">

            <img src="https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=300"
                 alt="Laptops">

            <h3>Laptops</h3>

        </a>


        <!-- Footwear -->

        <a href="${pageContext.request.contextPath}/products?category=Footwear"
           class="category-card">

            <img src="https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=300"
                 alt="Footwear">

            <h3>Footwear</h3>

        </a>


        <!-- Accessories -->

        <a href="${pageContext.request.contextPath}/products?category=Accessories"
           class="category-card">

            <img src="https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=300"
                 alt="Accessories">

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
