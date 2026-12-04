
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>

<head>
    <title>All Products</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/style.css">
</head>

<body>

    <jsp:include page="header.jsp"/>

    <!-- Category Heading -->
    <div class="products-heading">

        <c:choose>

            <c:when test="${not empty selectedCategory}">
                <h2>${selectedCategory} Products</h2>
            </c:when>

            <c:otherwise>
                <h2>Explore All Products</h2>
            </c:otherwise>

        </c:choose>

    </div>


    <!-- Search and Category Filter -->
    <form action="${pageContext.request.contextPath}/products"
          method="get"
          class="product-filter">

        <input type="text"
               name="keyword"
               placeholder="Search products..."
               value="${keyword}">

        <select name="category">

            <option value="">All Categories</option>

            <option value="Mobiles"
                ${selectedCategory == 'Mobiles' ? 'selected' : ''}>
                Mobiles
            </option>

            <option value="Laptops"
                ${selectedCategory == 'Laptops' ? 'selected' : ''}>
                Laptops
            </option>

            <option value="Footwear"
                ${selectedCategory == 'Footwear' ? 'selected' : ''}>
                Footwear
            </option>

            <option value="Accessories"
                ${selectedCategory == 'Accessories' ? 'selected' : ''}>
                Accessories
            </option>

        </select>

        <button type="submit">Search</button>

    </form>


    <!-- Product Display -->
    <div class="products-grid">

        <c:forEach var="p" items="${products}">

            <div class="product-card">

                <!-- Product Image -->
                <div class="product-image-box">

                    <img src="${pageContext.request.contextPath}${p.imagePath}"
                         alt="${p.productName}"
                         class="product-img">

                </div>


                <!-- Product Information -->
                <div class="product-info">

                    <h3>${p.productName}</h3>

                    <p>Category: ${p.category}</p>

                    <h4>₹${p.price}</h4>


                    <!-- Product Buttons -->
                    <div class="product-actions">

                        <a href="${pageContext.request.contextPath}/product/${p.pid}"
                           class="view-btn">
                            View Details
                        </a>

                        <form action="${pageContext.request.contextPath}/cart/add"
                              method="post">

                            <input type="hidden"
                                   name="pid"
                                   value="${p.pid}">

                            <button type="submit" class="cart-btn">
                                Add to Cart
                            </button>

                        </form>

                    </div>

                </div>

            </div>

        </c:forEach>


        <!-- No Products Found -->
        <c:if test="${empty products}">

            <div class="no-products">

                <h3>No products found!</h3>

                <p>Try another product name or category.</p>

                <a href="${pageContext.request.contextPath}/products">
                    View All Products
                </a>

            </div>

        </c:if>

    </div>


    <jsp:include page="footer.jsp"/>

</body>
</html>
