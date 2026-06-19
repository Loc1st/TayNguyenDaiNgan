<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Đăng bài viết mới</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body class="bg-light">

    <jsp:include page="admin_header.jsp" />

    <div class="container py-4">
        <div class="bg-white p-4 rounded shadow-sm" style="max-width: 800px; margin: 0 auto;">
            <h2 class="mb-4 text-primary">📰 Đăng bài viết mới</h2>

            <form action="${pageContext.request.contextPath}/admin/add-news" method="POST" enctype="multipart/form-data">

                <div class="mb-3">
                    <label class="form-label fw-bold">Tiêu đề bài viết</label>
                    <input type="text" class="form-control" name="tieuDe" placeholder="Nhập tiêu đề (VD: Top 5 quán bún bò ngon nhất...)" required />
                </div>

                <div class="mb-3">
                    <label class="form-label fw-bold">Nội dung</label>
                    <textarea class="form-control" rows="8" name="noiDung" placeholder="Viết nội dung chi tiết của bài viết tại đây..." required></textarea>
                </div>

                <div class="mb-3">
                    <label class="form-label fw-bold">Ảnh minh họa (Tùy chọn)</label>
                    <input type="file" class="form-control" name="anhBaiViet" accept="image/*" />
                    <small class="text-muted">Chỉ chấp nhận các định dạng ảnh (.jpg, .png, .jpeg)</small>
                </div>

                <div class="text-end mt-4">
                    <a href="${pageContext.request.contextPath}/admin/news" class="btn btn-secondary px-4 me-2">Hủy</a>
                    <button type="submit" class="btn btn-primary px-4">Đăng Bài Viết</button>
                </div>

            </form>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>