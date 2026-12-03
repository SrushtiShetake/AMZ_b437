
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1.0">

<title>My Profile | Amazon</title>

<link rel="stylesheet"
      href="${pageContext.request.contextPath}/style.css">

</head>

<body>

    <!-- Header -->
    <header class="profile-header">

        <div class="logo">

            <h1>amazon</h1>

            <span>Online Shopping</span>

        </div>

        <nav>

            <a href="${pageContext.request.contextPath}/">
                Home
            </a>

            <a href="${pageContext.request.contextPath}/products">
                Products
            </a>

            <a href="${pageContext.request.contextPath}/logout">
                Logout
            </a>

        </nav>

    </header>

    <!-- Profile Section -->
    <main class="profile-container">

        <div class="profile-card">

            <div class="profile-title">

                <h2>My Profile</h2>

                <p>Welcome to your account!</p>

            </div>

            <div class="profile-details">

                <div class="detail-box">

                    <label>Customer ID</label>

                    <p>${customer.cid}</p>

                </div>

                <div class="detail-box">

                    <label>Full Name</label>

                    <p>${customer.name}</p>

                </div>

                <div class="detail-box">

                    <label>Email Address</label>

                    <p>${customer.email}</p>

                </div>

                <div class="detail-box">

                    <label>Mobile Number</label>

                    <p>${customer.mobile}</p>

                </div>

                <div class="detail-box">

                    <label>Username</label>

                    <p>${customer.username}</p>

                </div>

                <div class="detail-box full-width">

                    <label>Address</label>

                    <p>${customer.address}</p>

                </div>

            </div>

            <!-- Profile Buttons -->
            <div class="profile-buttons">

                <a href="${pageContext.request.contextPath}/products"
                   class="shop-btn">

                    Continue Shopping

                </a>

                <a href="${pageContext.request.contextPath}/"
                   class="home-btn">

                    Back to Home

                </a>

            </div>

        </div>

    </main>

    <!-- Footer -->
    <footer class="profile-footer">

        <p>
            © 2026 Amazon Online Shopping. All Rights Reserved.
        </p>

    </footer>

</body>
</html>
