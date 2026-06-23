<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="../../layouts/Header.jsp"/>

<div class="container py-4">

    <h2>
        Chi tiết đơn hàng #${order.maDonHang}
    </h2>

    <div class="card mb-3">
        <div class="card-body">

            <p>
                <strong>Khách hàng:</strong>
                ${order.hoTen}
            </p>

            <p>
                <strong>Địa chỉ:</strong>
                ${order.diaChiGiaoHang}
            </p>

            <p>
                <strong>Thanh toán:</strong>
                ${order.phuongThucThanhToan}
            </p>

            <p>
                <strong>Tổng tiền:</strong>
                ${order.tongTien}
            </p>

        </div>
    </div>

    <table class="table table-bordered">

        <thead>

        <tr>
            <th>Sản phẩm</th>
            <th>Số lượng</th>
            <th>Đơn giá</th>
            <th>Thành tiền</th>
        </tr>

        </thead>

        <tbody>

        <c:forEach var="ct" items="${orderDetails}">

            <tr>

                <td>${ct.tenSanPham}</td>

                <td>${ct.soLuong}</td>

                <td>${ct.donGia}</td>

                <td>${ct.tongTien}</td>

            </tr>

        </c:forEach>

        </tbody>

    </table>

    <a
            href="${pageContext.request.contextPath}/admin?action=qldonhang"
            class="btn btn-secondary">

        ← Quay lại

    </a>

</div>

<jsp:include page="../../layouts/Footer.jsp"/>