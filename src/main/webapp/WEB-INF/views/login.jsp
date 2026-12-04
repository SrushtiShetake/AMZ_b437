
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Amazon | Login</title>

<link rel="stylesheet"
    href="${pageContext.request.contextPath}/style.css">

</head>

<body>

    <!-- Header -->
    <header class="login-header">

        <h1>Amazon</h1>

        <nav>
            <a href="${pageContext.request.contextPath}/">Home</a>

            <a href="${pageContext.request.contextPath}/register">
                Register
            </a>
        </nav>

    </header>

    <!-- Login Message -->
    <h3 class="success-message">${msg}</h3>

    <!-- Login Section -->
    <div class="login-container">

        <div class="login-card">

            <h1 class="brand-name">Amazon</h1>

            <h2>LOGIN</h2>

            <p class="welcome-text">
                Welcome back! Login to your account.
            </p>

            <form action="${pageContext.request.contextPath}/verify-login"
                  method="post">

                <label>Username</label>

                <input type="text"
                       name="username"
                       placeholder="Enter your username"
                       required>

                <label>Password</label>

                <input type="password"
                       name="password"
                       placeholder="Enter your password"
                       required>

                <button type="submit">
                    Login
                </button>

            </form>

            <p class="or-text">OR</p>

            <p class="register-text">

                New to Amazon?

                <a href="${pageContext.request.contextPath}/register">
                    Create Your Account
                </a>

            </p>

            <a class="back-home"
               href="${pageContext.request.contextPath}/home">

                Back to Home

            </a>

        </div>

    </div>

</body>
</html>
