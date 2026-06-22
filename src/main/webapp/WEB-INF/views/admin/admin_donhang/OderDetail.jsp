<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>

<jsp:include page="admin_header.jsp" />

<div class="container py-4">
    <div class="row">
        <div class="col-12" style="padding-top: 8rem !important;">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/admin/donhang">Quản lý Đơn hàng</a></li>
                    <li class="breadcrumb-item active">Đơn hàng #${order.maDonHang}</li>
                </ol>
            </nav>
        </div>
    </div>

    <h2 class="mb-4">Chi tiết đơn hàng #${order.maDonHang}</h2>

    <div class="card mb-4">
        <div class="card-header">
            <h5>Thông tin khách hàng</h5>
        </div>
        <div class="card-body">
            <div class="row">
                <div class="col-md-6">
                    <p><strong>Họ tên:</strong> <c:out value="${order.hoTen}" /></p>
                    <p><strong>Email:</strong> <c:out value="${order.email}" /></p>
                </div>
                <div class="col-md-6">
                    <p><strong>Số điện thoại:</strong> <c:out value="${order.soDienThoai}" /></p>
                    <p><strong>Địa chỉ giao hàng:</strong> <c:out value="${order.diaChiGiaoHang}" /></p>
                </div>
            </div>
        </div>
    </div>

    <div class="card mb-4">
        <div class="card-header">
            <h5>Thông tin đơn hàng</h5>
        </div>
        <div class="card-body">
            <div class="row">
                <div class="col-md-6">
                    <p><strong>Ngày đặt:</strong>
                        <fmt:formatDate value="${order.ngayDat}" pattern="dd/MM/yyyy HH:mm" />
                    </p>
                    <p><strong>Phương thức thanh toán:</strong> <c:out value="${order.phuongThucThanhToan}" /></p>
                </div>
                <div class="col-md-6">
                    <p><strong>Tổng tiền:</strong>
                        <span class="text-primary fw-bold fs-5">
                            <fmt:formatNumber value="${order.tongTien}" pattern="#,###" />đ
                        </span>
                    </p>
                    <p><strong>Trạng thái:</strong>
                        <c:set var="statusText" value="Không xác định" />
                        <c:set var="badgeClass" value="secondary" />

                        <c:choose>
                            <c:when test="${order.trangThai == 0}">
                                <c:set var="statusText" value="Chờ duyệt" />
                                <c:set var="badgeClass" value="secondary" />
                            </c:when>
                            <c:when test="${order.trangThai == 1}">
                                <c:set var="statusText" value="Đang giao" />
                                <c:set var="badgeClass" value="primary" />
                            </c:when>
                            <c:when test="${order.trangThai == 2}">
                                <c:set var="statusText" value="Đã giao" />
                                <c:set var="badgeClass" value="success" />
                            </c:when>
                            <c:when test="${order.trangThai == 3}">
                                <c:set var="statusText" value="Hủy" />
                                <c:set var="badgeClass" value="danger" />
                            </c:when>
                        </c:choose>

                        <span class="badge bg-${badgeClass} ms-2 fs-6">${statusText}</span>
                    </p>
                </div>
            </div>
        </div>
    </div>

    <div class="card">
        <div class="card-header">
            <h5>Sản phẩm đã đặt</h5>
        </div>
        <div class="card-body">
            <c:choose>
                <c:when test="${not empty orderDetails}">
                    <div class="table-responsive">
                        <table class="table table-hover">
                            <thead>
                                <tr>
                                    <th>Sản phẩm</th>
                                    <th class="text-center">Số lượng</th>
                                    <th class="text-end">Đơn giá</th>
                                    <th class="text-end">Thành tiền</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="ct" items="${orderDetails}">
                                    <tr>
                                        <td><c:out value="${ct.tenSanPham}" /></td>
                                        <td class="text-center">${ct.soLuong}</td>
                                        <td class="text-end">
                                            <fmt:formatNumber value="${ct.donGia}" pattern="#,###" />đ
                                        </td>
                                        <td class="text-end">
                                            <fmt:formatNumber value="${ct.donGia * ct.soLuong}" pattern="#,###" />đ
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:when>
                <c:otherwise>
                    <p>Không có sản phẩm nào trong đơn hàng này.</p>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <a href="${pageContext.request.contextPath}/admin/donhang" class="btn btn-secondary mt-4">← Quay lại danh sách đơn hàng</a>
</div>

<jsp:include page="../layouts/Footer.jsp" />