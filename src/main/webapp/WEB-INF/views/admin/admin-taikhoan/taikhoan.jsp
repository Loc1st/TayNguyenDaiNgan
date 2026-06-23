<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="../../layouts/Header.jsp"/>

<div class="container py-4" style="min-height:70vh;">

    <h2 class="mb-4 text-center">
        👤 Quản lý Tài khoản
    </h2>

    <table class="table table-bordered table-striped">

        <thead class="table-dark">
        <tr>
            <th>ID</th>
            <th>Họ tên</th>
            <th>Tên đăng nhập</th>
            <th>Email</th>
            <th>SĐT</th>
            <th>Địa chỉ</th>
            <th>Vai trò</th>
            <th>Thao tác</th>
        </tr>
        </thead>

        <tbody>

        <c:forEach var="u" items="${taikhoan}">

            <tr
                    <c:if test="${u.vaiTro == 1}">
                        style="background:#fffbe6;font-weight:600;"
                    </c:if>
            >

                <td>${u.uid}</td>
                <td>${u.hoTen}</td>
                <td>${u.tenDangNhap}</td>
                <td>${u.email}</td>
                <td>${u.soDienThoai}</td>
                <td>${u.diaChi}</td>

                <td>

                    <c:choose>

                        <c:when test="${u.vaiTro == 1}">
                            <span class="badge bg-warning text-dark">
                                Admin
                            </span>
                        </c:when>

                        <c:otherwise>
                            <span class="badge bg-secondary">
                                User
                            </span>
                        </c:otherwise>

                    </c:choose>

                </td>

                <td>

                    <form method="post"
                          action="${pageContext.request.contextPath}/admin?action=updatevaitro">

                        <input type="hidden"
                               name="uid"
                               value="${u.uid}">

                        <c:choose>

                            <c:when test="${u.vaiTro == 0}">

                                <input type="hidden"
                                       name="vaitro"
                                       value="1">

                                <button
                                        class="btn btn-sm btn-outline-warning">

                                    Cấp quyền Admin

                                </button>

                            </c:when>

                            <c:otherwise>

                                <input type="hidden"
                                       name="vaitro"
                                       value="0">

                                <button
                                        class="btn btn-sm btn-outline-secondary">

                                    Bỏ quyền Admin

                                </button>

                            </c:otherwise>

                        </c:choose>

                    </form>

                </td>

            </tr>

        </c:forEach>

        </tbody>

    </table>

</div>

<jsp:include page="../../layouts/Footer.jsp"/>