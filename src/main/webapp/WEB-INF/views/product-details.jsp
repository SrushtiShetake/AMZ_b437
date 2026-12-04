<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Product Details</title>
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/style.css">
</head>
<body>

<div class="product-details-container">

    <div class="product-details-image">
        <img src="${product.imagePath}" alt="${product.productName}">
    </div>

    <div class="product-details-info">

        <h2>${product.productName}</h2>

        <p>Category: ${product.category}</p>

        <h3>Price: ₹${product.price}</h3>

        <p>${product.description}</p>

        <p>Available Stock: ${product.stock}</p>

        <a href="${pageContext.request.contextPath}/products">
            Continue Shopping
        </a>
		<form action="${pageContext.request.contextPath}/cart/add"
		      method="post">

		    <input type="hidden"
		           name="pid"
		           value="${product.pid}">

		    <button type="submit" class="shop-btn">
		        Add to Cart
		    </button>

		</form>
    </div>

</div>

</body>
</html>