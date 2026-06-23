<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="../../layouts/Header.jsp"/>

<div class="container py-4">

    <h2 class="mb-4">
        ✏️ Sửa tin tức
    </h2>

    <form
            action="${pageContext.request.contextPath}/admin?action=edittintuc&id=${baiviet.maBaiViet}"
            method="post"
            enctype="multipart/form-data">

        <input type="hidden"
               name="id"
               value="${baiviet.maBaiViet}">

        <div class="mb-3">

            <label class="form-label">
                Tiêu đề
            </label>

            <input
                    type="text"
                    name="tieude"
                    class="form-control"
                    value="${baiviet.tieuDe}"
                    required>

        </div>

        <div class="mb-3">

            <label class="form-label">
                Tóm tắt
            </label>

            <textarea
                    name="tomtat"
                    rows="3"
                    class="form-control"
                    required>${baiviet.tomTat}</textarea>

        </div>

        <div class="mb-3">

            <label class="form-label">
                Nội dung
            </label>

            <textarea
                    name="noidung"
                    rows="6"
                    class="form-control"
                    required>${baiviet.noiDung}</textarea>

        </div>

        <div class="mb-3">

            <label class="form-label">
                Trạng thái
            </label>

            <select
                    name="trangthai"
                    class="form-control">

                <option value="1"
                ${baiviet.trangThai == 1 ? 'selected' : ''}>
                    Hiện
                </option>

                <option value="0"
                ${baiviet.trangThai == 0 ? 'selected' : ''}>
                    Ẩn
                </option>

            </select>

        </div>

        <div class="mb-3">

            <label class="form-label">
                Ảnh
            </label>

            <input
                    type="file"
                    name="anhbaiviet"
                    class="form-control">

            <input
                    type="hidden"
                    name="anhbaiviet_current"
                    value="${baiviet.anhBaiViet}">

            <br>

            <img
                    src="${pageContext.request.contextPath}/assets/images/baiviet/${baiviet.anhBaiViet}"
                    width="120">

        </div>

        <button
                type="submit"
                class="btn btn-primary">

            Lưu thay đổi

        </button>

    </form>

</div>

<jsp:include page="../../layouts/Footer.jsp"/>