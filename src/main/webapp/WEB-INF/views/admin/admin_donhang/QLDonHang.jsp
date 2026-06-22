<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>

<jsp:include page="admin_header.jsp" />

<div class="container py-4" style="min-height: 70vh;">

    <c:if test="${not empty sessionScope.success}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            ${sessionScope.success}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
        <c:remove var="success" scope="session" />
    </c:if>

    <c:if test="${not empty sessionScope.error}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            ${sessionScope.error}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
        <c:remove var="error" scope="session" />
    </c:if>

    <h2 class="mb-4 text-center">📦 Quản lý Đơn hàng</h2>
    <table class="table table-bordered table-striped">
        <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Khách hàng</th>
                <th>Tổng tiền</th>
                <th>Ngày đặt</th>
                <th>Trạng thái</th>
                <th>Cập nhật</th>
                <th>Chi tiết</th>
            </tr>
        </thead>
        <tbody>
            <c:choose>
                <c:when test="${not empty danhSachDonHang}">
                    <c:forEach var="dh" items="${danhSachDonHang}">
                        <tr>
                            <td>${dh.maDonHang}</td>
                            <td><c:out value="${empty dh.hoTen ? 'N/A' : dh.hoTen}" /></td>
                            <td>
                                <fmt:formatNumber value="${dh.tongTien}" pattern="#,###" />đ
                            </td>
                            <td>
                                <fmt:formatDate value="${dh.ngayDat}" pattern="dd/MM/yyyy HH:mm" />
                            </td>

                            <td>
                                <c:set var="statusText" value="N/A" />
                                <c:set var="badgeClass" value="secondary" />

                                <c:choose>
                                    <c:when test="${dh.trangThai == 0}">
                                        <c:set var="statusText" value="Chờ duyệt" />
                                        <c:set var="badgeClass" value="secondary" />
                                    </c:when>
                                    <c:when test="${dh.trangThai == 1}">
                                        <c:set var="statusText" value="Đang giao" />
                                        <c:set var="badgeClass" value="primary" />
                                    </c:when>
                                    <c:when test="${dh.trangThai == 2}">
                                        <c:set var="statusText" value="Đã giao" />
                                        <c:set var="badgeClass" value="success" />
                                    </c:when>
                                    <c:when test="${dh.trangThai == 3}">
                                        <c:set var="statusText" value="Hủy" />
                                        <c:set var="badgeClass" value="danger" />
                                    </c:when>
                                </c:choose>

                                <span class="badge bg-${badgeClass}">${statusText}</span>
                            </td>

                            <td>
                                <form method="POST" action="${pageContext.request.contextPath}/admin/donhang/update" style="display: inline;">
                                    <input type="hidden" name="maDonHang" value="${dh.maDonHang}">
                                    <div class="input-group input-group-sm">
                                        <select name="trangThai" class="form-select">
                                            <option value="0" ${dh.trangThai == 0 ? 'selected' : ''}>Chờ duyệt</option>
                                            <option value="1" ${dh.trangThai == 1 ? 'selected' : ''}>Đang giao</option>
                                            <option value="2" ${dh.trangThai == 2 ? 'selected' : ''}>Đã giao</option>
                                            <option value="3" ${dh.trangThai == 3 ? 'selected' : ''}>Hủy</option>
                                        </select>
                                        <button type="submit" class="btn btn-primary btn-sm" onclick="return confirm('Bạn có chắc muốn cập nhật trạng thái?')">Cập nhật</button>
                                    </div>
                                </form>
                            </td>

                            <td>
                                <a href="${pageContext.request.contextPath}/admin/donhang/chitiet?id=${dh.maDonHang}" class="btn btn-sm btn-info">
                                    <i class="bi bi-eye"></i> Chi tiết
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <tr>
                        <td colspan="7" class="text-center">Chưa có đơn hàng nào.</td>
                    </tr>
                </c:otherwise>
            </c:choose>
        </tbody>
    </table>
</div>

<jsp:include page="../layouts/Footer.jsp" />