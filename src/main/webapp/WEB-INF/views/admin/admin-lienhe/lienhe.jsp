<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<jsp:include page="../../layouts/Header.jsp"/>

<div class="container py-4" style="min-height:70vh;">

    <h2 class="mb-4 text-center">
        📧 Quản lý Liên hệ
    </h2>

    <table class="table table-bordered table-striped">

        <thead class="table-dark">

        <tr>
            <th>ID</th>
            <th>Họ tên</th>
            <th>Email</th>
            <th>SĐT</th>
            <th>Chủ đề</th>
            <th>Nội dung</th>
            <th>Ngày gửi</th>
            <th>Trạng thái</th>
            <th>Đánh dấu</th>
        </tr>

        </thead>

        <tbody>

        <c:forEach var="lh" items="${lienhe}">

            <tr>

                <td>${lh.maLienHe}</td>

                <td>${lh.hoTen}</td>

                <td>${lh.email}</td>

                <td>${lh.soDienThoai}</td>

                <td>${lh.chuDe}</td>

                <td>${lh.noiDung}</td>

                <td>

                    <fmt:formatDate
                            value="${lh.ngayGui}"
                            pattern="dd/MM/yyyy HH:mm"/>

                </td>

                <td>

                    <c:choose>

                        <c:when test="${lh.trangThai == 1}">
                            <span class="badge bg-success">
                                Đã xem
                            </span>
                        </c:when>

                        <c:otherwise>
                            <span class="badge bg-secondary">
                                Chưa xem
                            </span>
                        </c:otherwise>

                    </c:choose>

                </td>

                <td>

                    <form method="post"
                          action="${pageContext.request.contextPath}/admin?action=updatelienhe">

                        <input
                                type="hidden"
                                name="malienhe"
                                value="${lh.maLienHe}">

                        <input
                                type="hidden"
                                name="trangthai"
                                value="${lh.trangThai == 1 ? 0 : 1}">

                        <button
                                type="submit"
                                class="btn btn-sm
                                ${lh.trangThai == 1
                                ? 'btn-outline-success'
                                : 'btn-outline-secondary'}">

                            <c:choose>

                                <c:when test="${lh.trangThai == 1}">
                                    ✔️
                                </c:when>

                                <c:otherwise>
                                    👁️‍🗨️
                                </c:otherwise>

                            </c:choose>

                        </button>

                    </form>

                </td>

            </tr>

        </c:forEach>

        </tbody>

    </table>

</div>

<jsp:include page="../../layouts/Footer.jsp"/>