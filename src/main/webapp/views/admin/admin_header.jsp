<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<style>
    .admin-header {
        background: #343a40; /* Màu xám đen sang trọng của Bootstrap */
        padding: 15px 0;
        box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1); /* Đổ bóng nhẹ cho thanh menu */
    }
    .admin-header a {
        color: #f8f9fa;
        margin: 0 20px;
        text-decoration: none;
        font-weight: 500;
        font-size: 16px;
        transition: color 0.3s ease-in-out;
    }
    .admin-header a:hover {
        color: #ffc107; /* Đổi sang màu vàng khi di chuột vào */
        text-decoration: none;
    }
    .logout-btn {
        color: #dc3545 !important; /* Màu đỏ cho nút đăng xuất */
        font-weight: bold;
    }
    .logout-btn:hover {
        color: #f8d7da !important;
    }
</style>

<nav class="admin-header text-center">
    <a href="${pageContext.request.contextPath}/admin/products">📦 Quản lý Sản phẩm</a>
    <a href="${pageContext.request.contextPath}/admin/news">📰 Quản lý Bài viết</a>
    <a href="${pageContext.request.contextPath}/logout" class="logout-btn">🚪 Đăng xuất</a>
</nav>