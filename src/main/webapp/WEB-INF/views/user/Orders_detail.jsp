<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>

<jsp:include page="../layouts/Header.jsp" />

<div class="container py-4">
    <div class="row">
        <div class="col-12" style="padding-top: 7rem !important;">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/">Trang chủ</a></li>
                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/user/orders">Đơn hàng của tôi</a></li>
                    <li class="breadcrumb-item active">Đơn hàng #${order.maDonHang}</li>
                </ol>
            </nav>
        </div>
    </div>

    <h2 class="mb-4">Chi tiết đơn hàng #${order.maDonHang}</h2>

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
                    <p><strong>Địa chỉ giao hàng:</strong> <c:out value="${order.diaChiGiaoHang}" /></p>
                </div>
                <div class="col-md-6">
                    <p><strong>Phương thức thanh toán:</strong> <c:out value="${order.phuongThucThanhToan}" /></p>
                    <p><strong>Tổng tiền:</strong>
                        <span class="text-primary fw-bold fs-5">
                            <fmt:formatNumber value="${order.tongTien}" pattern="#,###" />đ
                        </span>
                    </p>
                    <p><strong>Trạng thái:</strong>
                        <%-- Xử lý logic hiển thị text và màu sắc Badge theo trạng thái --%>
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
                                <c:forEach var="item" items="${orderDetails}">
                                    <tr>
                                        <td>
                                            <div class="d-flex align-items-center">
                                                <c:if test="${not empty item.anhSanPham}">
                                                    <img src="${pageContext.request.contextPath}/assets/images/sanpham/${item.anhSanPham}"
                                                         alt="<c:out value='${item.tenSanPham}'/>"
                                                         class="me-3" style="width: 60px; height: 60px; object-fit: cover;">
                                                </c:if>
                                                <div>
                                                    <h6 class="mb-0"><c:out value="${item.tenSanPham}" /></h6>
                                                </div>
                                            </div>
                                        </td>
                                        <td class="text-center">${item.soLuong}</td>
                                        <td class="text-end">
                                            <fmt:formatNumber value="${item.donGia}" pattern="#,###" />đ
                                        </td>
                                        <td class="text-end fw-bold">
                                            <fmt:formatNumber value="${item.soLuong * item.donGia}" pattern="#,###" />đ
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                            <tfoot>
                                <tr>
                                    <td colspan="3" class="text-end fw-bold">Tổng cộng:</td>
                                    <td class="text-end fw-bold text-primary fs-5">
                                        <fmt:formatNumber value="${order.tongTien}" pattern="#,###" />đ
                                    </td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                </c:when>
                <c:otherwise>
                    <p class="text-muted">Không có thông tin chi tiết sản phẩm.</p>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <div class="text-center mt-4">
        <a href="${pageContext.request.contextPath}/user/orders" class="btn btn-secondary">← Quay lại danh sách đơn hàng</a>
        <a href="${pageContext.request.contextPath}/products" class="btn btn-primary">Tiếp tục mua sắm</a>
    </div>
</div>

<jsp:include page="../layouts/Footer.jsp" />