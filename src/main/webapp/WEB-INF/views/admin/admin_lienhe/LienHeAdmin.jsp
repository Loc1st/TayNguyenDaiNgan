<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>

<jsp:include page="admin_header.jsp" />

<div class="container py-4" style="min-height:70vh;">
    <h2 class="mb-4 text-center">📧 Quản lý Liên hệ</h2>
    <table class="table table-bordered table-striped">
        <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Họ tên</th>
                <th>Email</th>
                <th>Số điện thoại</th>
                <th>Nội dung</th>
                <th>Ngày gửi</th>
                <th>Trạng thái</th>
                <th>Đánh dấu</th>
            </tr>
        </thead>
        <tbody>
            <c:choose>
                <c:when test="${not empty danhSachLienHe}">
                    <c:forEach var="lienHe" items="${danhSachLienHe}">
                        <tr>
                            <td>${lienHe.maLienHe}</td>
                            <td><c:out value="${lienHe.hoTen}" /></td>
                            <td><c:out value="${lienHe.email}" /></td>
                            <td><c:out value="${lienHe.soDienThoai}" /></td>
                            <td><c:out value="${lienHe.noiDung}" /></td>

                            <td>
                                <fmt:formatDate value="${lienHe.ngayGui}" pattern="dd/MM/yyyy HH:mm" />
                            </td>

                            <td>
                                <c:choose>
                                    <c:when test="${lienHe.trangThai == 1}">
                                        <span class="badge bg-success">Đã xem</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-secondary">Chưa xem</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <td>
                                <form method="post" action="${pageContext.request.contextPath}/admin/lienhe/update" style="display:inline;">
                                    <input type="hidden" name="maLienHe" value="${lienHe.maLienHe}">
                                    <input type="hidden" name="trangThai" value="${lienHe.trangThai == 1 ? 0 : 1}">

                                    <button type="submit"
                                            class="btn btn-sm ${lienHe.trangThai == 1 ? 'btn-outline-success' : 'btn-outline-secondary'}"
                                            title="${lienHe.trangThai == 1 ? 'Đã xem' : 'Chưa xem'}">
                                        ${lienHe.trangThai == 1 ? '✔️' : '👁️‍🗨️'}
                                    </button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <tr><td colspan="8" class="text-center">Chưa có liên hệ nào.</td></tr>
                </c:otherwise>
            </c:choose>
        </tbody>
    </table>
</div>

<jsp:include page="../layouts/Footer.jsp" />