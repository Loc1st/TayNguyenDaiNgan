<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Sửa sản phẩm</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body class="bg-light p-4">
    <div class="container bg-white p-4 rounded shadow-sm" style="max-width: 800px;">
        <h2 class="mb-4 text-warning">✏️ Sửa sản phẩm</h2>

        <form action="${pageContext.request.contextPath}/admin/edit-product" method="POST">

            <div class="mb-3">
                <label class="form-label fw-bold">Mã sản phẩm</label>
                <input type="text" class="form-control bg-light" name="maSanPham" value="${product.maSanPham}" readonly />
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold">Tên sản phẩm</label>
                <input type="text" class="form-control" name="tenSanPham" value="${product.tenSanPham}" required />
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold">Phân loại món ăn</label>
                <select class="form-select" name="maDanhMuc">
                    <option value="DM01" ${product.maDanhMuc == 'DM01' ? 'selected' : ''}>Bún - Phở</option>
                    <option value="DM02" ${product.maDanhMuc == 'DM02' ? 'selected' : ''}>Cơm</option>
                    <option value="DM03" ${product.maDanhMuc == 'DM03' ? 'selected' : ''}>Các loại Bánh Huế</option>
                    <option value="DM04" ${product.maDanhMuc == 'DM04' ? 'selected' : ''}>Thức uống</option>
                </select>
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold">Số lượng (Phần)</label>
                <input type="number" class="form-control" name="soLuong" min="0" value="${product.soLuong}" required />
            </div>

            <div class="row">
                <div class="col-md-6 mb-3">
                    <label class="form-label fw-bold">Giá nhập (VNĐ)</label>
                    <input type="number" class="form-control" name="giaNhap" value="${product.giaNhap}" required />
                </div>

                <div class="col-md-6 mb-3">
                    <label class="form-label fw-bold">Giá bán (VNĐ)</label>
                    <input type="number" class="form-control" name="giaBan" value="${product.giaBan}" required />
                </div>
            </div>

            <div class="text-end mt-3">
                <a href="${pageContext.request.contextPath}/admin/products" class="btn btn-secondary px-4 me-2">Hủy bỏ</a>
                <button type="submit" class="btn btn-warning px-4">Lưu Thay Đổi</button>
            </div>

        </form>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>