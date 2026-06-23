<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>

<jsp:include page="../layouts/Header.jsp" />

<div class="container py-4">
    <h2 class="mb-4 text-center">📦 Lịch sử đơn hàng</h2>

    <c:choose>
        <%-- Kiểm tra nếu danh sách đơn hàng có dữ liệu --%>
        <c:when test="${not empty orders}">
            <div class="row">
                <c:forEach var="order" items="${orders}">
                    <div class="col-md-6 mb-4">
                        <div class="card">
                            <div class="card-header">
                                <h5 class="card-title mb-0">Đơn hàng #${order.maDonHang}</h5>
                            </div>
                            <div class="card-body">
                                <div class="row">
                                    <div class="col-sm-6">
                                        <p><strong>Ngày đặt:</strong><br>
                                        <fmt:formatDate value="${order.ngayDat}" pattern="dd/MM/yyyy HH:mm" /></p>
                                    </div>
                                    <div class="col-sm-6">
                                        <p><strong>Tổng tiền:</strong><br>
                                        <span class="text-primary fw-bold">
                                            <fmt:formatNumber value="${order.tongTien}" pattern="#,###" />đ
                                        </span></p>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-sm-6">
                                        <p><strong>Địa chỉ giao:</strong><br>
                                        <c:out value="${order.diaChiGiaoHang}" /></p>
                                    </div>
                                    <div class="col-sm-6">
                                        <p><strong>Thanh toán:</strong><br>
                                        <c:out value="${order.phuongThucThanhToan}" /></p>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-12">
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

                                        <span class="badge bg-${badgeClass} ms-2">${statusText}</span></p>
                                    </div>
                                </div>
                                <div class="text-center mt-3">
                                    <a href="${pageContext.request.contextPath}/user/order/detail?id=${order.maDonHang}" class="btn btn-primary">
                                        Xem chi tiết
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:when>

        <%-- Trường hợp không có đơn hàng nào --%>
        <c:otherwise>
            <div class="text-center py-5" style="min-height: 70vh;">
                <h4 class="text-muted">Bạn chưa có đơn hàng nào</h4>
                <p>Hãy đặt hàng để xem lịch sử đơn hàng tại đây.</p>
                <a href="${pageContext.request.contextPath}/products" class="btn btn-primary">Tiếp tục mua sắm</a>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<jsp:include page="../layouts/Footer.jsp" />