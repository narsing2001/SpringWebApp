<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(135deg, #2575fc, #6a11cb);
            font-family: Arial, sans-serif;
        }
        .login-card {
            background: #fff;
            padding: 40px;
            border-radius: 15px;
            max-width: 420px;
            width: 100%;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }
        .btn-primary { background: #6a11cb; border: none; }
        .btn-primary:hover { background: #2575fc; }
    </style>
</head>
<body>
<div class="login-card">
    <h3 class="text-center mb-4">Login</h3>

    <!-- Flash Messages -->
    <c:if test="${not empty successMsg}">
        <div class="alert alert-success text-center">${successMsg}</div>
    </c:if>
    <c:if test="${not empty errorMsg}">
        <div class="alert alert-danger text-center">${errorMsg}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/login" method="post">
        <div class="mb-3">
            <label>Email</label>
            <input type="email" name="email" class="form-control" placeholder="Enter your email" required>
        </div>
        <div class="mb-3">
            <label>Password</label>
            <input type="password" name="password" class="form-control" placeholder="Enter your password" required>
        </div>
        <div class="d-grid">
            <button type="submit" class="btn btn-primary btn-lg">Login</button>
        </div>
    </form>

    <div class="mt-3 text-center">
        Not registered? <a href="${pageContext.request.contextPath}/regPage">Register here</a>
    </div>
</div>
</body>
</html>
