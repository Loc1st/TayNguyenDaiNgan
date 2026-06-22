<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="../layouts/Header.jsp" />

<div class="container py-4" style="min-height:70vh;max-width:600px; padding-top: 8.5rem !important;">
    <h2 class="mb-4 text-center">👤 Thông tin tài khoản</h2>

    <c:if test="${not empty sessionScope.success}">
        <div class="alert alert-success text-center">
            ${sessionScope.success}
        </div>
        <c:remove var="success" scope="session" />
    </c:if>

    <form method="post" action="${pageContext.request.contextPath}/user/profile/update" class="border rounded p-4 bg-light shadow-sm">
        <div class="mb-3">
            <label class="form-label">Họ tên</label>
            <input type="text" name="hoTen" class="form-control" value="<c:out value='${user.hoTen}'/>" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Email</label>
            <input type="email" name="email" class="form-control" value="<c:out value='${user.email}'/>" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Số điện thoại</label>
            <input type="text" name="soDienThoai" class="form-control" value="<c:out value='${user.soDienThoai}'/>" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Địa chỉ</label>
            <input type="text" name="diaChi" class="form-control" value="<c:out value='${user.diaChi}'/>">
        </div>
        <button type="submit" class="btn btn-primary w-100">Cập nhật</button>
    </form>
</div>

<jsp:include page="../layouts/Footer.jsp" />