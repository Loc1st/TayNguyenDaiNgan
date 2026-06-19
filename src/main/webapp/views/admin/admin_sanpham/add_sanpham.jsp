<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Đăng sản phẩm mới</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body class="bg-light p-4">
    <div class="container bg-white p-4 rounded shadow-sm" style="max-width: 800px;">
        <h2 class="mb-4 text-primary">➕ Đăng sản phẩm mới (Ẩm Thực Huế)</h2>

        <form action="${pageContext.request.contextPath}/admin/add-product" method="POST">

            <div class="mb-3">
                <label class="form-label fw-bold">Mã sản phẩm</label>
                <input type="text" class="form-control" name="maSanPham" placeholder="VD: SP001" required />
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold">Tên sản phẩm</label>
                <input type="text" class="form-control" name="tenSanPham" placeholder="VD: Bún Bò Huế" required />
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold">Phân loại món ăn</label>
                <select class="form-select" name="maDanhMuc">
                    <option value="DM01">Bún - Phở</option>
                    <option value="DM02">Cơm</option>
                    <option value="DM03">Các loại Bánh Huế</option>
                    <option value="DM04">Thức uống</option>
                </select>
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold">Số lượng (Phần)</label>
                <input type="number" class="form-control" name="soLuong" min="1" value="1" required />
            </div>

            <div class="row">
                <div class="col-md-6 mb-3">
                    <label class="form-label fw-bold">Giá nhập (VNĐ)</label>
                    <input type="number" class="form-control" name="giaNhap" placeholder="VD: 30000" required />
                </div>

                <div class="col-md-6 mb-3">
                    <label class="form-label fw-bold">Giá bán (VNĐ)</label>
                    <input type="number" class="form-control" name="giaBan" placeholder="VD: 45000" required />
                </div>
            </div>

            <div class="text-end mt-3">
                <button type="submit" class="btn btn-primary px-4">Lưu Sản Phẩm</button>
            </div>

        </form>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>