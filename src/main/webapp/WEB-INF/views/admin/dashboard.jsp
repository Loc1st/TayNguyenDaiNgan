<%@ page contentType="text/html;charset=UTF-8" %>

<jsp:include page="admin_header.jsp"/>

<div class="container mt-4">

    <h2>Bảng Điều Khiển Quản Trị</h2>

    <div class="row mt-4">

        <div class="col-md-3">
            <a href="${pageContext.request.contextPath}/admin?action=products">
                Quản lý sản phẩm
            </a>
        </div>

        <div class="col-md-3">
            <a href="${pageContext.request.contextPath}/admin?action=news">
                Quản lý tin tức
            </a>
        </div>

        <div class="col-md-3">
            <a href="${pageContext.request.contextPath}/admin?action=orders">
                Quản lý đơn hàng
            </a>
        </div>

        <div class="col-md-3">
            <a href="${pageContext.request.contextPath}/admin?action=users">
                Quản lý tài khoản
            </a>
        </div>

    </div>

</div>