<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Ẩm Thực Huế</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@500;600;700;800&display=swap" rel="stylesheet">
<style>
    /* Hue Food Theme */
    :root {
        --primary-green: #146c43;
        --secondary-green: #0b3d2e;
        --accent-gold: #d4af37;
        --accent-gold-light: #f0c75e;

        --light-bg: #f7f3e9;
        --text-light: #f5f5f5;
        --text-dark: #1f2937;
    }

    .cta-content h2,
    .story-title,
    .intro-content h2,
    .hero-content h1{

        font-family: "Montserrat", sans-serif;
        font-weight: 800;
    }

    body {
        font-family: 'Poppins', sans-serif;
    }

    /* Navbar */
    .navbar-custom {
        background: linear-gradient(
                135deg,
                #0b3d2e 0%,
                #146c43 60%,
                #1f8a5b 100%
        );

        border-bottom: 2px solid rgba(212,175,55,.35);

        box-shadow:
                0 8px 25px rgba(0,0,0,.25);
    }

    .navbar-brand {
        font-size: 1.6rem;
        font-weight: 700;
        color: #f0c75e !important;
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
        color: #f7f3e9 !important;
        font-weight: 500;
        font-size: 0.95rem;
        transition: all 0.3s ease;
        position: relative;
        padding: 0.5rem 1rem !important;
        margin: 0 0.25rem;
    }

    .navbar-custom .nav-link:hover {
        color: #f0c75e !important;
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
        color: #f0c75e;
        display: inline-block;
    }

    .navbar-custom .nav-link:hover .bi {
        transform: scale(1.15);
        background: linear-gradient(90deg, #fbbf24, #d97706);
        -webkit-background-clip: text;
        background-clip: text;
        -webkit-text-fill-color: transparent;
        color: transparent;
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
            background: linear-gradient(
                    90deg,
                    #d4af37,
                    #f0c75e
            );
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
            <img src="${pageContext.request.contextPath}/assets/images/logo-img/logo.png" alt="Logo Ẩm Thực Huế" width="50">
            <span>Tây Nguyên Đại Ngàn</span>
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
                    <c:when test="${not empty sessionScope.user}">
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                                <i class="bi bi-person-circle"></i>
                                <span class="d-none d-md-inline ms-2">${sessionScope.user.hoTen}</span>
                            </a>
                            <ul class="dropdown-menu dropdown-menu-end">

                                <c:if test="${sessionScope.user.vaiTro == 1}">

                                    <li>
                                        <h6 class="dropdown-header">Quản trị</h6>
                                    </li>

                                    <li>
                                        <a class="dropdown-item"
                                           href="${pageContext.request.contextPath}/admin?action=qlsanpham">
                                            <i class="bi bi-box-seam me-2"></i>
                                            Quản lý Sản phẩm
                                        </a>
                                    </li>

                                    <li>
                                        <a class="dropdown-item"
                                           href="${pageContext.request.contextPath}/admin?action=qltintuc">
                                            <i class="bi bi-newspaper me-2"></i>
                                            Quản lý Tin tức
                                        </a>
                                    </li>

                                    <li>
                                        <a class="dropdown-item"
                                           href="${pageContext.request.contextPath}/admin?action=qldonhang">
                                            <i class="bi bi-receipt me-2"></i>
                                            Quản lý Đơn hàng
                                        </a>
                                    </li>

                                    <li>
                                        <a class="dropdown-item"
                                           href="${pageContext.request.contextPath}/admin?action=qllienhe">
                                            <i class="bi bi-envelope-at me-2"></i>
                                            Quản lý Liên hệ
                                        </a>
                                    </li>

                                    <li>
                                        <a class="dropdown-item"
                                           href="${pageContext.request.contextPath}/admin?action=qltaikhoan">
                                            <i class="bi bi-people me-2"></i>
                                            Quản lý Tài khoản
                                        </a>
                                    </li>

                                    <li><hr class="dropdown-divider"></li>

                                </c:if>

                                <!-- USER -->

                                <li>
                                    <a class="dropdown-item"
                                       href="${pageContext.request.contextPath}/user/profile">
                                        <i class="bi bi-person-lines-fill me-2"></i>
                                        Quản lý tài khoản
                                    </a>
                                </li>

                                <li>
                                    <a class="dropdown-item"
                                       href="${pageContext.request.contextPath}/user/orders">
                                        <i class="bi bi-receipt me-2"></i>
                                        Đơn hàng của tôi
                                    </a>
                                </li>

                                <li>
                                    <a class="dropdown-item text-danger"
                                       href="${pageContext.request.contextPath}/logout">
                                        <i class="bi bi-box-arrow-right me-2"></i>
                                        Đăng xuất
                                    </a>
                                </li>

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
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
