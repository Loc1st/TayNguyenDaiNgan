<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<jsp:include page="../layouts/Header.jsp"/>
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/assets/css/sanpham.css">

<main>

  <!-- HERO -->
  <section class="hero">
    <div class="hero-overlay"></div>

    <div class="hero-content">

            <span class="badge badge-dark">
                Thực đơn phong phú
            </span>

      <h1>
        Khám Phá
        <span class="text-accent">
        Đặc Sản Tây Nguyên
    </span>
      </h1>

      <p>
        Cà phê Buôn Ma Thuột, bò một nắng, mật ong rừng,
        mắc ca và những sản vật nổi tiếng từ đất đỏ bazan.
      </p>

    </div>

  </section>

  <!-- PRODUCTS -->
  <section class="products-section">

    <div class="container">

      <form action="${pageContext.request.contextPath}/products"
            method="get">


        <input type="text"
               name="search"
               value="${search}"
               placeholder="Tìm cà phê, mật ong, mắc ca...">

        <button type="submit">
          Tìm kiếm
        </button>

      </form>

      <c:if test="${not empty search}">

        <h2 class="text-center mb-4">

          Kết quả tìm kiếm cho:

          "<strong>${search}</strong>"

        </h2>

      </c:if>

      <div class="products-grid">

        <c:forEach var="sp" items="${products}">

          <div class="product-card">

            <div class="product-image">

              <a href="${pageContext.request.contextPath}/products?action=detail&id=${sp.maSanPham}">

                <img src="${pageContext.request.contextPath}/assets/images/sanpham/${sp.anhSanPham}"
                     alt="${sp.tenSanPham}">

              </a>

              <a href="${pageContext.request.contextPath}/cart?action=add&id=${sp.maSanPham}"
                 class="btn-add-cart">
                Thêm vào giỏ
              </a>

            </div>

            <div class="product-info">

                            <span class="product-category">

                                ${sp.tenDanhMuc}

                            </span>

              <h3>

                  ${sp.tenSanPham}

              </h3>

              <p>

                  ${sp.moTa}

              </p>

              <div class="product-footer">

                <div class="product-price">

                                    <span class="price-current">

                                        <fmt:formatNumber value="${sp.giaBan}" pattern="#,###" />đ

                                    </span>

                </div>

                <span class="product-sold">

                                    Còn ${sp.soLuong} sản phẩm

                                </span>

              </div>

            </div>

          </div>

        </c:forEach>

      </div>

    </div>

  </section>

</main>

<jsp:include page="../layouts/Footer.jsp"/>