
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Checkout - AMZ</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/style.css">
</head>

<body>

<jsp:include page="header.jsp"/>

<div class="checkout-container">

    <h2>Billing & Delivery Details</h2>

    <form action="${pageContext.request.contextPath}/place-order"
          method="post">

        <div class="billing-section">

            <h3>Customer Information</h3>

            <label>Full Name</label>
            <input type="text" name="fullName"
                   placeholder="Enter your full name" required>

            <label>Email Address</label>
            <input type="email" name="email"
                   placeholder="Enter your email" required>

            <label>Phone Number</label>
            <input type="tel" name="phone"
                   pattern="[0-9]{10}"
                   maxlength="10"
                   placeholder="10-digit mobile number" required>

            <h3>Delivery Address</h3>

            <label>Address</label>
            <textarea name="address"
                      placeholder="House number, street, area"
                      required></textarea>

            <label>City</label>
            <input type="text" name="city"
                   placeholder="Enter city" required>

            <label>State</label>
            <input type="text" name="state"
                   placeholder="Enter state" required>

            <label>PIN Code</label>
            <input type="text" name="pincode"
                   pattern="[0-9]{6}"
                   maxlength="6"
                   placeholder="6-digit PIN code" required>

        </div>

        <div class="billing-summary">

            <h3>Order Summary</h3>

            <c:forEach var="item" items="${cartItems}">
                <div class="billing-product">

                    <span>
                        ${item.product.productName}
                        (x ${item.quantity})
                    </span>

                    <span>
                        ₹${item.subtotal}
                    </span>

                </div>
            </c:forEach>

            <hr>

            <h3>Total Amount: ₹${total}</h3>

            <h3>Payment Method</h3>

            <p>Cash on Delivery (COD)</p>

            <button type="submit" class="place-order-btn">
                Place Order
            </button>

            <a href="${pageContext.request.contextPath}/cart"
               class="back-cart-btn">
                Back to Cart
            </a>

        </div>

    </form>

</div>

<jsp:include page="footer.jsp"/>

</body>
</html>
