<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Ẩm Thực Huế</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<style>
    /* Hue Food Theme */
    :root {
        --primary-yellow: #fbbf24;
        --secondary-orange: #f59e0b;
        --dark-brown: #78350f;
        --light-bg: #fefce8;
        --text-dark: #3f2f1c;
    }

    body {
        font-family: 'Poppins', sans-serif;
    }

    /* Navbar */
    .navbar-custom {
        background: linear-gradient(135deg, #ffffff 0%, #fffbf0 50%, #fef3e2 100%);
        box-shadow: 0 8px 20px rgba(120, 53, 15, 0.25);
        padding: 1rem 0;
        border-bottom: 2px solid rgba(120, 53, 15, 0.4);
    }

    .navbar-brand {
        font-size: 1.6rem;
        font-weight: 700;
        color: #78350f !important;
        display: flex;
        align-items: center;
        gap: 0.75rem;
        transition: all 0.3s ease;
    }

    .navbar-brand img {
        border-radius: 50%;
        border: 3px solid #78350f;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
    }

    /* Menu link */
    .navbar-custom .nav-link {
        color: #78350f !important;
        font-weight: 500;
        font-size: 0.95rem;
        transition: all 0.3s ease;
        position: relative;
        padding: 0.5rem 1rem !important;
        margin: 0 0.25rem;
    }

    .navbar-custom .nav-link:hover {
        color: #d97706 !important;
    }

    /* Underline hover */
    .navbar-custom .nav-link::after {
        content: '';
        position: absolute;
        bottom: 0;
        left: 50%;
        width: 0;
        height: 3px;
        background: linear-gradient(90deg, #fbbf24, #d97706);
        transition: all 0.3s ease;
        transform: translateX(-50%);
        border-radius: 2px;
    }

    .navbar-custom .nav-link:hover::after {
        width: 60%;
    }

    /* Search dropdown */
    .search-dropdown {
        min-width: 300px;
        padding: 1.2rem;
        border-radius: 12px;
        box-shadow: 0 12px 32px rgba(0, 0, 0, 0.15);
        background: #fff7ed;
    }

    .search-dropdown input {
        border: 2px solid #fbbf24;
        border-radius: 8px;
        padding: 0.7rem 1rem;
        font-size: 0.9rem;
        color: var(--text-dark);
        background-color: #ffffff;
    }

    .search-dropdown input:focus {
        border-color: #78350f;
        box-shadow: 0 0 0 4px rgba(251, 191, 36, 0.3);
    }

    .search-dropdown .btn-warning {
        background: linear-gradient(135deg, #fbbf24 0%, #f59e0b 100%) !important;
        color: #78350f !important;
        border-radius: 8px;
        font-weight: 600;
        box-shadow: 0 4px 12px rgba(120, 53, 15, 0.3);
    }

    /* Icons */
    .navbar-custom .bi {
        font-size: 1.25rem;
        transition: all 0.3s ease;
    }

    .navbar-custom .nav-link:hover .bi {
        transform: scale(1.15);
        color: linear-gradient(90deg, #fbbf24, #d97706);
    }

    /* Cart badge */
    .badge {
        font-size: 0.75rem;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
    }

    /* Dropdown menu */
    .dropdown-menu {
        border-radius: 12px;
        box-shadow: 0 12px 32px rgba(0, 0, 0, 0.15);
        background: #fff7ed;
        padding: 0.75rem 0;
    }

    .dropdown-item {
        color: var(--text-dark);
        transition: 0.3s;
        font-weight: 500;
    }

    .dropdown-item:hover {
        background: linear-gradient(135deg, #fbbf24, #f59e0b);
        color: #78350f;
        border-radius: 8px;
    }

    .dropdown-item.text-danger:hover {
        background: #fecaca !important;
        color: #7f1d1d !important;
    }

    /* Mobile */
    @media (max-width: 991px) {
        .navbar-custom {
            padding: 0.75rem 0;
        }

        .navbar-brand {
            font-size: 1.3rem;
        }

        .navbar-brand img {
            width: 35px !important;
        }

        .navbar-custom .nav-link::after {
            display: none;
        }

        .search-dropdown {
            min-width: 100%;
            margin-top: 0.5rem;
        }
        .navbar.fixed-top {
            z-index: 1040 !important;
        }
        .position-relative > .dropdown-menu {
            z-index: 1070 !important;
        }
    }
</style>

<nav class="navbar navbar-expand-lg navbar-custom fixed-top">
    <div class="container-fluid px-3 px-md-4">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/">
            <img src="${pageContext.request.contextPath}/views/logo-img/logo.png" alt="Logo Ẩm Thực Huế" width="50">
            <span>Ẩm Thực Huế</span>
        </a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav mx-auto">
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/home">Trang chủ</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/about">Giới thiệu</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/products">Sản phẩm</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/news">Tin tức</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/contact">Liên hệ</a>
                </li>
            </ul>

            <ul class="navbar-nav d-flex align-items-center gap-2">

                <li class="nav-item">
                    <div class="position-relative d-inline-block">
                        <a class="nav-link p-2" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                        <i class="bi bi-search fs-5"></i>
                    </a>

                    <div class="dropdown-menu dropdown-menu-end search-dropdown p-4 shadow-lg border-0"
                         style="width: 360px; min-width: 300px; z-index: 1070 !important; margin-top: 12px; border-radius: 16px;">
                        <form class="d-flex gap-3" action="${pageContext.request.contextPath}/search" method="GET">
                            <input class="form-control form-control-lg rounded-pill border-2 border-warning"
                                   type="search" name="keyword" placeholder="Tìm mắm, bánh bèo, chè Huế..." autocomplete="off" required autofocus>
                            <button class="btn btn-warning btn-lg rounded-pill px-4 shadow" type="submit">Tìm</button>
                        </form>
                        <div class="dropdown-divider my-3"></div>
                        <small class="text-muted px-2">Gõ tên món hoặc nguyên liệu để tìm nhanh</small>
                    </div>
                    </div>
                </li>

                <li class="nav-item">
                    <a class="nav-link position-relative" href="${pageContext.request.contextPath}/cart">
                        <i class="bi bi-cart-fill"></i>
                        <c:if test="${not empty sessionScope.cartSize && sessionScope.cartSize > 0}">
                            <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger">
                                ${sessionScope.cartSize}
                            </span>
                        </c:if>
                    </a>
                </li>

                <c:choose>
                    <c:when test="${not empty sessionScope.loggedInUser}">
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                                <i class="bi bi-person-circle"></i>
                                <span class="d-none d-md-inline ms-2">${sessionScope.loggedInUser.tenDangNhap}</span>
                            </a>
                            <ul class="dropdown-menu dropdown-menu-end">
                                <c:if test="${sessionScope.loggedInUser.tenDangNhap == 'admin'}">
                                    <li><a class="dropdown-item" href="${pageContext.request.contextPath}/admin/products"><i class="bi bi-gear me-2"></i>Quản trị</a></li>
                                    <li><hr class="dropdown-divider"></li>
                                </c:if>
                                <li><a class="dropdown-item text-danger" href="${pageContext.request.contextPath}/logout"><i class="bi bi-box-arrow-right me-2"></i>Đăng xuất</a></li>
                            </ul>
                        </li>
                    </c:when>
                    <c:otherwise>
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/login">
                                <i class="bi bi-box-arrow-in-right"></i>
                                <span class="d-none d-md-inline ms-1">Đăng nhập</span>
                            </a>
                        </li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>