
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>AMZ - Products</title>

<link rel="stylesheet"
      href="${pageContext.request.contextPath}/style.css">

</head>

<body>

    <!-- Header -->
    <%@ include file="header.jsp" %>

    <!-- Heading -->
    <section class="heading">

        <h1>Our Products</h1>

        <p>Explore our latest collection</p>

    </section>

    <!-- Product Container -->
    <div class="product-container">

        <c:choose>

            <c:when test="${not empty products}">

                <c:forEach var="p" items="${products}">

                    <div class="product-card">

                        <div class="image-box">

                            <img src="${p.imagePath}"
                                 alt="${p.productName}"
                                 onerror="this.src='https://placehold.co/300x200?text=Product+Image'">

                        </div>

                        <div class="product-info">

                            <h3>${p.productName}</h3>

                            <p class="category">
                                ${p.category}
                            </p>

                            <h2 class="price">
                                ₹ ${p.price}
                            </h2>

                            <button type="button">
                                Buy Now
                            </button>

                        </div>

                    </div>

                </c:forEach>

            </c:when>

            <c:otherwise>

                <h2>No Products Available!</h2>

            </c:otherwise>

        </c:choose>

    </div>

    <!-- Footer -->
    <%@ include file="footer.jsp" %>

</body>
</html>
