<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="../../layouts/Header.jsp"/>

<div class="container py-4">

    <h2 class="mb-4">
        ✏️ Sửa sản phẩm
    </h2>

    <form
            action="${pageContext.request.contextPath}/admin?action=editsanpham&id=${sanpham.maSanPham}"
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
                    value="${sanpham.maSanPham}"
                    readonly>

        </div>

        <div class="mb-3">

            <label class="form-label">
                Phân loại món ăn
            </label>

            <select
                    name="madanhmuc"
                    class="form-control">

                <c:forEach var="dm" items="${danhmuc}">

                    <option
                            value="${dm.maDanhMuc}"
                        ${dm.maDanhMuc == sanpham.maDanhMuc ? 'selected' : ''}>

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
                    value="${sanpham.tenSanPham}"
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
                    required>${sanpham.moTa}</textarea>

        </div>

        <div class="mb-3">

            <label class="form-label">
                Số lượng
            </label>

            <input
                    type="number"
                    name="soluong"
                    class="form-control"
                    value="${sanpham.soLuong}"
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
                    value="${sanpham.giaBan}"
                    required>

        </div>

        <div class="mb-3">

            <label class="form-label">
                Ảnh mới
            </label>

            <input
                    type="file"
                    name="anhsanpham"
                    class="form-control">

            <input
                    type="hidden"
                    name="anhsanpham_current"
                    value="${sanpham.anhSanPham}">

            <br>

            <img
                    src="${pageContext.request.contextPath}/assets/images/sanpham/${sanpham.anhSanPham}"
                    width="100">

        </div>

        <button
                type="submit"
                class="btn btn-primary">

            Lưu thay đổi

        </button>

    </form>

</div>

<jsp:include page="../../layouts/Footer.jsp"/>