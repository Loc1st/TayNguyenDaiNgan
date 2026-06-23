<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="../../layouts/Header.jsp"/>

<div class="container py-4" style="min-height:70vh;">

    <h2 class="mb-4 text-center">
        📦 Quản lý Đơn hàng
    </h2>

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

        <c:forEach var="dh" items="${donhang}">

            <tr>

                <td>${dh.maDonHang}</td>

                <td>${dh.hoTen}</td>

                <td>${dh.tongTien}</td>

                <td>${dh.ngayDat}</td>

                <td>

                    <c:choose>

                        <c:when test="${dh.trangThai == 0}">
                            <span class="badge bg-secondary">
                                Chờ duyệt
                            </span>
                        </c:when>

                        <c:when test="${dh.trangThai == 1}">
                            <span class="badge bg-primary">
                                Đang giao
                            </span>
                        </c:when>

                        <c:when test="${dh.trangThai == 2}">
                            <span class="badge bg-success">
                                Đã giao
                            </span>
                        </c:when>

                        <c:otherwise>
                            <span class="badge bg-danger">
                                Hủy
                            </span>
                        </c:otherwise>

                    </c:choose>

                </td>

                <td>

                    <form method="post"
                          action="${pageContext.request.contextPath}/admin?action=updatedonhang">

                        <input type="hidden"
                               name="madonhang"
                               value="${dh.maDonHang}">

                        <select name="trangthai"
                                class="form-select form-select-sm">

                            <option value="0">Chờ duyệt</option>
                            <option value="1">Đang giao</option>
                            <option value="2">Đã giao</option>
                            <option value="3">Hủy</option>

                        </select>

                        <button class="btn btn-primary btn-sm mt-2">
                            Cập nhật
                        </button>

                    </form>

                </td>

                <td>

                    <a
                            href="${pageContext.request.contextPath}/admin?action=orderDetail&id=${dh.maDonHang}"
                            class="btn btn-info btn-sm">

                        Chi tiết

                    </a>

                </td>

            </tr>

        </c:forEach>

        </tbody>

    </table>

</div>

<jsp:include page="../../layouts/Footer.jsp"/>