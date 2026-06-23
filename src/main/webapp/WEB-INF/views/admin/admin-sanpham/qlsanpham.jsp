<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<jsp:include page="../../layouts/Header.jsp"/>

<div class="container py-4" style="min-height:70vh;">

    <h2 class="mb-4 text-center">
        📦 Quản lý Sản phẩm
    </h2>

    <table class="table table-bordered table-striped">

        <thead class="table-dark">

        <tr>
            <th>ID</th>
            <th>Tên sản phẩm</th>
            <th>Số lượng</th>
            <th>Giá bán</th>
            <th>Hình ảnh</th>
            <th>Thao tác</th>
        </tr>

        </thead>

        <tbody>

        <c:forEach var="sp" items="${sanpham}">

            <tr>

                <td>${sp.maSanPham}</td>

                <td>${sp.tenSanPham}</td>

                <td>${sp.soLuong}</td>

                <td>
                    <fmt:formatNumber
                            value="${sp.giaBan}"
                            pattern="#,###"/>đ
                </td>

                <td>

                    <img
                            src="${pageContext.request.contextPath}/assets/images/sanpham/${sp.anhSanPham}"
                            width="50">

                </td>

                <td>

                    <a
                            href="${pageContext.request.contextPath}/admin?action=editsanpham&id=${sp.maSanPham}"
                            class="btn btn-sm btn-primary">

                        Sửa

                    </a>

                    <a
                            href="${pageContext.request.contextPath}/admin?action=deletesanpham&id=${sp.maSanPham}"
                            class="btn btn-sm btn-danger"
                            onclick="return confirm('Bạn có chắc muốn xóa?')">

                        Xóa

                    </a>

                </td>

            </tr>

        </c:forEach>

        </tbody>

    </table>

    <a
            href="${pageContext.request.contextPath}/admin?action=addsanpham"
            class="btn btn-success mt-3">

        ➕ Đăng sản phẩm mới

    </a>

</div>

<jsp:include page="../../layouts/Footer.jsp"/>