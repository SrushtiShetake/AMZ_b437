
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Order Successful - AMZ</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/style.css">
</head>

<body>

<jsp:include page="header.jsp"/>

<div class="success-container">

    <h1>✓ Order Placed Successfully!</h1>

    <p>Thank you for shopping with AMZ.</p>

    <h3>Order Details</h3>

    <p><strong>Order ID:</strong> ${order.orderId}</p>

    <p><strong>Name:</strong> ${order.fullName}</p>

    <p><strong>Phone:</strong> ${order.phone}</p>

    <p><strong>Delivery Address:</strong>
        ${order.address}, ${order.city},
        ${order.state} - ${order.pincode}
    </p>

    <p><strong>Payment Method:</strong>
        ${order.paymentMethod}
    </p>

    <p><strong>Order Status:</strong>
        ${order.orderStatus}
    </p>

    <h3>Products Ordered</h3>

    <c:forEach var="item" items="${order.items}">
        <div class="success-product">
            <span>${item.productName} × ${item.quantity}</span>
            <span>₹${item.subtotal}</span>
        </div>
    </c:forEach>

    <h2>Total Paid on Delivery: ₹${order.totalAmount}</h2>

    <a href="${pageContext.request.contextPath}/products"
       class="continue-shopping-btn">
        Continue Shopping
    </a>

</div>

<jsp:include page="footer.jsp"/>

</body>
</html>
