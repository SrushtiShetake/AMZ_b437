<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>

    <title>My Shopping Cart</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/style.css">

</head>

<body>

<jsp:include page="header.jsp"/>

<h2>My Shopping Cart</h2>

<c:choose>

    <c:when test="${empty cartItems}">

        <h3>Your Cart is Empty!</h3>

        <a href="${pageContext.request.contextPath}/products">
            Continue Shopping
        </a>

    </c:when>

    <c:otherwise>

        <div class="cart-container">

            <c:forEach var="item" items="${cartItems}">

                <div class="cart-item">

                    <img
                        src="${pageContext.request.contextPath}${item.product.imagePath}"
                        alt="${item.product.productName}">

                    <div class="cart-item-details">

                        <h3>${item.product.productName}</h3>

                        <p>Category: ${item.product.category}</p>

                        <p>Price: ₹${item.product.price}</p>

                        <p>Subtotal: ₹${item.subtotal}</p>

                        <!-- Update Quantity -->

                        <form action="${pageContext.request.contextPath}/cart/update"
                              method="post">

                            <input type="hidden"
                                   name="pid"
                                   value="${item.product.pid}">

                            <label>Quantity:</label>

                            <input type="number"
                                   name="quantity"
                                   value="${item.quantity}"
                                   min="1"
                                   max="${item.product.stock}"
                                   required>

                            <button type="submit">
                                Update
                            </button>

                        </form>

                        <!-- Remove Product -->

                        <a href="${pageContext.request.contextPath}/cart/remove?pid=${item.product.pid}">
                            Remove
                        </a>

                    </div>

                </div>

            </c:forEach>

        </div>

        <div class="cart-total">

            <h2>Total Amount: ₹${total}</h2>

            <a href="${pageContext.request.contextPath}/products">
                Continue Shopping
            </a>

            <a href="${pageContext.request.contextPath}/checkout"
               class="shop-btn">
                Proceed to Checkout
            </a>

        </div>

    </c:otherwise>

</c:choose>

<jsp:include page="footer.jsp"/>

</body>
</html>