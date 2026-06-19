<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Admin - Quản lý Sản phẩm</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body class="bg-light">

    <%-- <jsp:include page="/WEB-INF/views/admin/admin-header.jsp" /> --%>

    <div class="container py-4">
        <h2 class="mb-4 text-center text-primary">📦 Quản lý Sản phẩm (Ẩm Thực Huế)</h2>

        <div class="table-responsive bg-white p-3 rounded shadow-sm">
            <table class="table table-bordered table-hover align-middle">
                <thead class="table-dark text-center">
                    <tr>
                        <th>Mã SP</th>
                        <th>Tên sản phẩm</th>
                        <th>Mã Danh mục</th>
                        <th>Số lượng</th>
                        <th>Giá nhập</th>
                        <th>Giá bán</th>
                        <th>Thao tác</th>
                    </tr>
                </thead>
                <tbody>
                    <c:if test="${empty productList}">
                        <tr>
                            <td colspan="7" class="text-center text-danger fw-bold py-3">
                                Chưa có sản phẩm nào trong cơ sở dữ liệu!
                            </td>
                        </tr>
                    </c:if>

                    <c:forEach var="item" items="${productList}">
                        <tr>
                            <td class="text-center fw-bold">${item.maSanPham}</td>
                            <td>${item.tenSanPham}</td>
                            <td class="text-center">${item.maDanhMuc}</td>
                            <td class="text-center">${item.soLuong}</td>
                            <td class="text-end">${item.giaNhap} đ</td>
                            <td class="text-end text-success fw-bold">${item.giaBan} đ</td>
                            <td class="text-center">
                                <a href="${pageContext.request.contextPath}/admin/edit-product?id=${item.maSanPham}" class="btn btn-sm btn-primary">✏️ Sửa</a>

                                <a href="${pageContext.request.contextPath}/admin/delete-product?id=${item.maSanPham}"
                                   class="btn btn-sm btn-danger"
                                   onclick="return confirm('Bạn có chắc chắn muốn xóa món [ ${item.tenSanPham} ] không?');">
                                   🗑️ Xóa
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>

        <a href="${pageContext.request.contextPath}/admin/add-product" class="btn btn-success mt-3 shadow-sm">➕ Đăng sản phẩm mới</a>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>