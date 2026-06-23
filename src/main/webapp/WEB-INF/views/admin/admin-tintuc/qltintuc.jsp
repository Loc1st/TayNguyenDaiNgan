<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<jsp:include page="../../layouts/Header.jsp"/>

<div class="container py-4" style="min-height:70vh;">

    <h2 class="mb-4 text-center">
        📰 Quản lý Tin tức
    </h2>

    <table class="table table-bordered table-striped">

        <thead class="table-dark">
        <tr>
            <th>ID</th>
            <th>Tiêu đề</th>
            <th>Ngày đăng</th>
            <th>Ảnh</th>
            <th>Trạng thái</th>
            <th>Thao tác</th>
        </tr>
        </thead>

        <tbody>

        <c:forEach var="bv" items="${baiviet}">

            <tr>

                <td>${bv.maBaiViet}</td>

                <td>${bv.tieuDe}</td>

                <td>
                    <fmt:formatDate
                            value="${bv.ngayDang}"
                            pattern="dd/MM/yyyy"/>
                </td>

                <td>
                    <img
                            src="${pageContext.request.contextPath}/assets/images/baiviet/${bv.anhBaiViet}"
                            width="50">
                </td>

                <td>
                        ${bv.trangThai == 1 ? 'Hiện' : 'Ẩn'}
                </td>

                <td>

                    <a
                            href="${pageContext.request.contextPath}/admin?action=edittintuc&id=${bv.maBaiViet}"
                            class="btn btn-sm btn-primary">
                        Sửa
                    </a>

                    <a
                            href="${pageContext.request.contextPath}/admin?action=deletetintuc&id=${bv.maBaiViet}"
                            class="btn btn-sm btn-danger"
                            onclick="return confirm('Bạn có chắc muốn xóa?')">
                        Xóa
                    </a>

                </td>

            </tr>

        </c:forEach>

        </tbody>

    </table>

    <a
            href="${pageContext.request.contextPath}/admin?action=addtintuc"
            class="btn btn-success mt-3">

        ➕ Đăng tin tức mới

    </a>

</div>

<jsp:include page="../../layouts/Footer.jsp"/>