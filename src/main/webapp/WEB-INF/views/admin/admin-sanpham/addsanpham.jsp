<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="../../layouts/Header.jsp"/>

<div class="container py-4">

    <h2 class="mb-4">
        ➕ Đăng sản phẩm mới
    </h2>

    <form
            action="${pageContext.request.contextPath}/admin?action=addsanpham"
            method="post"
            enctype="multipart/form-data">

        <div class="mb-3">

            <label class="form-label">
                Mã sản phẩm
            </label>

            <input
                    type="text"
                    name="masanpham"
                    class="form-control"
                    required>

        </div>

        <div class="mb-3">

            <label class="form-label">
                Phân loại món ăn
            </label>

            <select
                    name="madanhmuc"
                    class="form-control"
                    required>

                <c:forEach var="dm" items="${danhmuc}">

                    <option value="${dm.maDanhMuc}">
                            ${dm.tenDanhMuc}
                    </option>

                </c:forEach>

            </select>

        </div>

        <div class="mb-3">

            <label class="form-label">
                Tên sản phẩm
            </label>

            <input
                    type="text"
                    name="tensanpham"
                    class="form-control"
                    required>

        </div>

        <div class="mb-3">

            <label class="form-label">
                Mô tả sản phẩm
            </label>

            <textarea
                    name="mota"
                    class="form-control"
                    rows="3"
                    required></textarea>

        </div>

        <div class="mb-3">

            <label class="form-label">
                Số lượng
            </label>

            <input
                    type="number"
                    name="soluong"
                    class="form-control"
                    required>

        </div>

        <div class="mb-3">

            <label class="form-label">
                Giá bán
            </label>

            <input
                    type="number"
                    name="giaban"
                    class="form-control"
                    required>

        </div>

        <div class="mb-3">

            <label class="form-label">
                Ảnh
            </label>

            <input
                    type="file"
                    name="anhsanpham"
                    class="form-control">

        </div>

        <button
                type="submit"
                class="btn btn-success">

            Thêm sản phẩm

        </button>

    </form>

</div>

<jsp:include page="../../layouts/Footer.jsp"/>