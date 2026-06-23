<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<jsp:include page="../layouts/Header.jsp"/>
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/assets/css/sanpham_chitiet.css">

<main class="product-detail">

  <div class="product-detail-card">

    <div class="product-detail-grid" style="display:flex;">

      <div class="product-detail-image">

        <img src="${pageContext.request.contextPath}/assets/images/sanpham/${sanpham.anhSanPham}"
             alt="${sanpham.tenSanPham}">

      </div>

      <div class="product-detail-info">

                <span class="product-category">

                  ${sanpham.tenDanhMuc}

                </span>

        <h1 class="product-title">

          ${sanpham.tenSanPham}

        </h1>

        <div class="product-price">

          <fmt:formatNumber value="${sp.giaBan}" pattern="#,###" />đ

        </div>

        <div class="product-stock">

          Còn ${sanpham.soLuong} phần

        </div>

        <p class="product-description">

          ${sanpham.moTa}

        </p>

        <form
                action="${pageContext.request.contextPath}/cart?action=add"
                method="get"
                class="product-actions">

          <input
                  type="hidden"
                  name="id"
                  value="${sanpham.maSanPham}">

          <input
                  type="hidden"
                  name="soluong"
                  value="1">

          <button class="btn-add-cart">
            Thêm vào giỏ hàng
          </button>

        </form>

      </div>

    </div>

    <div class="product-reviews">

      <h2 class="reviews-title">

        Đánh giá khách hàng

      </h2>

      <jsp:include page="DanhGia.jsp"/>

    </div>

  </div>

</main>

<jsp:include page="../layouts/Footer.jsp"/>