<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Admin - Quản lý Tin tức</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body class="bg-light">

    <jsp:include page="admin_header.jsp" />

    <div class="container py-4">
        <h2 class="mb-4 text-center text-primary">📰 Quản lý Tin tức (Bài viết)</h2>

        <div class="table-responsive bg-white p-3 rounded shadow-sm">
            <table class="table table-bordered table-hover align-middle">
                <thead class="table-dark text-center">
                    <tr>
                        <th style="width: 8%">Mã BV</th>
                        <th style="width: 35%">Tiêu đề</th>
                        <th style="width: 15%">Người đăng</th>
                        <th style="width: 17%">Ngày đăng</th>
                        <th style="width: 10%">Ảnh</th>
                        <th style="width: 15%">Thao tác</th>
                    </tr>
                </thead>
                <tbody>
                    <c:if test="${empty newsList}">
                        <tr>
                            <td colspan="6" class="text-center text-danger fw-bold py-3">
                                Chưa có bài viết/tin tức nào được đăng!
                            </td>
                        </tr>
                    </c:if>

                    <c:forEach var="item" items="${newsList}">
                        <tr>
                            <td class="text-center fw-bold">${item.maBaiViet}</td>
                            <td>${item.tieuDe}</td>
                            <td class="text-center">${item.nguoiDang}</td>

                            <td class="text-center">
                                <fmt:formatDate value="${item.ngayDang}" pattern="dd/MM/yyyy HH:mm" />
                            </td>

                            <td class="text-center text-muted small">
                                <c:choose>
                                    <c:when test="${not empty item.anhBaiViet}">
                                        🖼️ ${item.anhBaiViet}
                                    </c:when>
                                    <c:otherwise>
                                        Không có
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <td class="text-center">
                                <a href="${pageContext.request.contextPath}/admin/edit-news?id=${item.maBaiViet}" class="btn btn-sm btn-primary">✏️ Sửa</a>

                                <a href="${pageContext.request.contextPath}/admin/delete-news?id=${item.maBaiViet}"
                                   class="btn btn-sm btn-danger"
                                   onclick="return confirm('Bạn có chắc chắn muốn xóa bài viết [ ${item.tieuDe} ] không? Hành động này không thể hoàn tác!');">
                                   🗑️ Xóa
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>

        <a href="${pageContext.request.contextPath}/admin/add-news" class="btn btn-success mt-3 shadow-sm">➕ Đăng tin tức mới</a>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>