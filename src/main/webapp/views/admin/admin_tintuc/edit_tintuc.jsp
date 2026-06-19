<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Sửa bài viết</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body class="bg-light">

    <jsp:include page="admin_header.jsp" />

    <div class="container py-4">
        <div class="bg-white p-4 rounded shadow-sm" style="max-width: 800px; margin: 0 auto;">
            <h2 class="mb-4 text-warning">✏️ Sửa bài viết (Tin tức)</h2>

            <form action="${pageContext.request.contextPath}/admin/edit-news" method="POST" enctype="multipart/form-data">

                <div class="mb-3">
                    <label class="form-label fw-bold">Mã bài viết</label>
                    <input type="text" class="form-control bg-light" name="maBaiViet" value="${news.maBaiViet}" readonly />
                </div>

                <div class="mb-3">
                    <label class="form-label fw-bold">Tiêu đề</label>
                    <input type="text" class="form-control" name="tieuDe" value="${news.tieuDe}" required />
                </div>

                <div class="mb-3">
                    <label class="form-label fw-bold">Nội dung</label>
                    <textarea class="form-control" rows="8" name="noiDung" required>${news.noiDung}</textarea>
                </div>

                <div class="mb-3">
                    <label class="form-label fw-bold">Ảnh minh họa (Chỉ chọn nếu muốn thay đổi ảnh khác)</label>
                    <input type="file" class="form-control" name="anhBaiViet" accept="image/*" />
                    <small class="text-muted d-block mt-1">
                        Ảnh hiện tại: <span class="text-primary">${not empty news.anhBaiViet ? news.anhBaiViet : 'Chưa có ảnh'}</span>
                    </small>
                </div>

                <div class="text-end mt-4">
                    <a href="${pageContext.request.contextPath}/admin/news" class="btn btn-secondary px-4 me-2">Hủy bỏ</a>
                    <button type="submit" class="btn btn-warning px-4">Lưu Thay Đổi</button>
                </div>

            </form>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>