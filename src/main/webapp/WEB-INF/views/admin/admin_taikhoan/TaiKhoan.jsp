<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="admin_header.jsp" />

<div class="container py-4" style="min-height:70vh;">
    <h2 class="mb-4 text-center">👤 Quản lý Tài khoản</h2>
    <table class="table table-bordered table-striped">
        <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Họ tên</th>
                <th>Tên đăng nhập</th>
                <th>Email</th>
                <th>Số điện thoại</th>
                <th>Địa chỉ</th>
                <th>Vai trò</th>
                <th>Thao tác</th>
            </tr>
        </thead>
        <tbody>
            <c:choose>
                <c:when test="${not empty danhSachNguoiDung}">
                    <c:forEach var="user" items="${danhSachNguoiDung}">
                        <tr style="${user.vaiTro == 1 ? 'background:#fffbe6;font-weight:600;' : ''}">
                            <td>${user.uid}</td>
                            <td><c:out value="${user.hoTen}" /></td>
                            <td><c:out value="${user.tenDangNhap}" /></td>
                            <td><c:out value="${user.email}" /></td>
                            <td><c:out value="${user.soDienThoai}" /></td>
                            <td><c:out value="${user.diaChi}" /></td>

                            <td>
                                <c:choose>
                                    <c:when test="${user.vaiTro == 1}">
                                        <span class="badge bg-warning text-dark">Admin</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-secondary">User</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <td>
                                <form method="post" action="${pageContext.request.contextPath}/admin/taikhoan/update-role" style="display:inline;">
                                    <input type="hidden" name="uid" value="${user.uid}">

                                    <c:choose>
                                        <c:when test="${user.vaiTro == 0}">
                                            <input type="hidden" name="vaiTro" value="1">
                                            <button type="submit" class="btn btn-sm btn-outline-warning"
                                                    onclick="return confirm('Chuyển user này thành admin?')">
                                                Cấp quyền Admin
                                            </button>
                                        </c:when>
                                        <c:otherwise>
                                            <input type="hidden" name="vaiTro" value="0">
                                            <button type="submit" class="btn btn-sm btn-outline-secondary"
                                                    onclick="return confirm('Bỏ quyền admin, chuyển về user?')">
                                                Bỏ quyền Admin
                                            </button>
                                        </c:otherwise>
                                    </c:choose>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <tr><td colspan="8" class="text-center">Chưa có tài khoản nào.</td></tr>
                </c:otherwise>
            </c:choose>
        </tbody>
    </table>
</div>

<jsp:include page="../layouts/Footer.jsp" />