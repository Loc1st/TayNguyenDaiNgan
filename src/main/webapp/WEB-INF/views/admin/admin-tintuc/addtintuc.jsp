<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="../../layouts/Header.jsp"/>

<div class="container py-4">

    <h2 class="mb-4">
        📰 Đăng tin tức mới
    </h2>

    <form
            action="${pageContext.request.contextPath}/admin?action=addtintuc"
            method="post"
            enctype="multipart/form-data">

        <div class="mb-3">

            <label class="form-label">
                Tiêu đề
            </label>

            <input
                    type="text"
                    name="tieude"
                    class="form-control"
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
                    required></textarea>

        </div>

        <div class="mb-3">

            <label class="form-label">
                Nội dung
            </label>

            <textarea
                    name="noidung"
                    rows="6"
                    class="form-control"
                    required></textarea>

        </div>

        <div class="mb-3">

            <label class="form-label">
                Ảnh bài viết
            </label>

            <input
                    type="file"
                    name="anhbaiviet"
                    class="form-control">

        </div>

        <button
                type="submit"
                class="btn btn-primary">

            Đăng bài

        </button>

    </form>

</div>

<jsp:include page="../../layouts/Footer.jsp"/>