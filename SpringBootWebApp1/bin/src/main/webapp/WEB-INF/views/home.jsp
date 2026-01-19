<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>MyShop - Home</title>

    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        /* Custom Tailwind + Bootstrap hybrid styling */
        body { font-family: 'Segoe UI', sans-serif; background-color: #f3f3f3; }
        .navbar-custom { background-color: #131921; }
        .navbar-custom .nav-link, .navbar-custom .navbar-brand { color: white; }
        .navbar-custom .nav-link:hover { color: #f3a847; }
        .category-bar a:hover { text-decoration: underline; color: #f3a847; }
        .product-card img { height: 200px; object-fit: cover; }
        footer { background-color: #131921; color: white; }
    </style>
</head>
<body class="flex flex-col min-h-screen">

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-custom px-4 py-3">
    <a class="navbar-brand fw-bold flex items-center" href="#">
        <i class="bi bi-cart4 text-warning me-2"></i> MyShop
    </a>

    <form class="d-flex mx-auto" role="search">
        <input class="form-control w-96 rounded-l-md" type="search" placeholder="Search products..." aria-label="Search">
        <button class="btn btn-warning rounded-r-md">
            <i class="bi bi-search"></i>
        </button>
    </form>

    <ul class="navbar-nav ms-auto flex items-center">
        <li class="nav-item me-3">
            Hello, <b>${loggedUser.name}</b>
        </li>
        <li class="nav-item me-3">
            <a class="nav-link" href="#">Orders</a>
        </li>
        <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/logout">Logout</a>
        </li>
    </ul>
</nav>

<!-- Category Bar -->
<div class="category-bar bg-gray-800 text-white py-2 px-6 flex space-x-4 overflow-x-auto">
    <a href="#" class="hover:text-yellow-400">All</a>
    <a href="#" class="hover:text-yellow-400">Electronics</a>
    <a href="#" class="hover:text-yellow-400">Fashion</a>
    <a href="#" class="hover:text-yellow-400">Mobiles</a>
    <a href="#" class="hover:text-yellow-400">Books</a>
    <a href="#" class="hover:text-yellow-400">Appliances</a>
    <a href="#" class="hover:text-yellow-400">Home & Kitchen</a>
</div>

<!-- Products Grid -->
<div class="container mt-6 mb-6">
    <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-6">

        <!-- Sample Product Card -->
        <div class="product-card bg-white rounded-lg shadow-md p-4 flex flex-col">
            <img src="https://m.media-amazon.com/images/I/61CGHv6kmWL._AC_UL320_.jpg" alt="Smart Watch" class="mb-3 rounded">
            <h6 class="font-semibold text-gray-800">Smart Watch</h6>
            <p class="text-gray-500">₹2,999</p>
            <button class="mt-auto btn btn-warning w-full">Add to Cart</button>
        </div>

        <div class="product-card bg-white rounded-lg shadow-md p-4 flex flex-col">
            <img src="https://m.media-amazon.com/images/I/71U2SiHgBiL._AC_UL320_.jpg" alt="Bluetooth Headphones" class="mb-3 rounded">
            <h6 class="font-semibold text-gray-800">Bluetooth Headphones</h6>
            <p class="text-gray-500">₹1,499</p>
            <button class="mt-auto btn btn-warning w-full">Add to Cart</button>
        </div>

        <div class="product-card bg-white rounded-lg shadow-md p-4 flex flex-col">
            <img src="https://m.media-amazon.com/images/I/61nY3uG2TCL._AC_UL320_.jpg" alt="Wireless Mouse" class="mb-3 rounded">
            <h6 class="font-semibold text-gray-800">Wireless Mouse</h6>
            <p class="text-gray-500">₹699</p>
            <button class="mt-auto btn btn-warning w-full">Add to Cart</button>
        </div>

        <div class="product-card bg-white rounded-lg shadow-md p-4 flex flex-col">
            <img src="https://m.media-amazon.com/images/I/61mpMH5TzkL._AC_UL320_.jpg" alt="Keyboard" class="mb-3 rounded">
            <h6 class="font-semibold text-gray-800">Keyboard</h6>
            <p class="text-gray-500">₹899</p>
            <button class="mt-auto btn btn-warning w-full">Add to Cart</button>
        </div>

    </div>
</div>

<!-- Footer -->
<footer class="mt-auto py-4 text-center">
    <p>© 2026 MyShop | Inspired by Amazon UI</p>
</footer>

</body>
</html>
