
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

   	<%@ include file="header.jsp" %>

    <!-- Navigation Bar -->
    <nav class="navbar">

        <a href="index.jsp">Home</a>
        <a href="#">All Products</a>

    </nav>
	<h3 class="success-message">${msg}</h3>

    <!-- Hero Section -->
    <section class="hero">

        <div class="hero-content">

            <h2>
                Discover amazing deals on Electronics,
                Fashion, Home & More!
            </h2>

			<a href="${pageContext.request.contextPath}/products"
			   class="shop-btn">
			    Shop Now →
			</a>
			

        </div>

        <div class="hero-image">

            <div class="shopping-bag">
                🛍️
            </div>

        </div>

    </section>

	<%@ include file="footer.jsp" %>
    
</body>
</html>
