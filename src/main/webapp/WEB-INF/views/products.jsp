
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

	<%@ include file="header.jsp" %>

<section class="heading">
    <h1>Our Products</h1>
    <p>Explore our latest collection</p>
</section>

<div class="product-container">

    <c:forEach var="p" items="${products}">

        <div class="product-card">

            <div class="image-box">
                <img src="${pageContext.request.contextPath}/${p.imagePath}"
                     alt="${p.productName}">
            </div>

            <div class="product-info">

                <h3>${p.productName}</h3>

                <p class="category">${p.category}</p>

                <h2 class="price">₹ ${p.price}</h2>

                <button type="button">Buy Now</button>

            </div>

        </div>

    </c:forEach>

</div>

<%@ include file="footer.jsp" %>
</body>
</html>
