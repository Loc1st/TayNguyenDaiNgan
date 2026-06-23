<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="../layouts/Header.jsp"/>
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/assets/css/giohang.css">

<main>

  <!-- HERO -->
  <section class="hero">
    <div class="hero-overlay"></div>

    <div class="hero-content">
            <span class="badge badge-dark">
                Đặt hàng online
            </span>

      <h1>
        Giỏ Hàng
        <span class="text-accent">Của Bạn</span>
      </h1>

      <p>
        Kiểm tra đơn hàng và tiến hành thanh toán
      </p>
    </div>
  </section>

  <section class="cart-section">

    <div class="container">

      <div class="cart-layout">

        <!-- CART -->

        <div class="cart-items">

          <div class="cart-header">

            <h2>

              Sản phẩm trong giỏ

              <span class="item-count">

                                (${tongSoLuong} món)

                            </span>

            </h2>

            <a class="btn-clear"
               href="${pageContext.request.contextPath}/cart?action=clear">

              Xóa tất cả

            </a>

          </div>

          <c:choose>

            <c:when test="${empty cart}">

              <p>Giỏ hàng đang trống.</p>

            </c:when>

            <c:otherwise>

              <c:forEach var="item" items="${cart}">

                <div class="cart-item">

                  <div class="item-image">

                    <img
                            src="${pageContext.request.contextPath}/assets/images/sanpham/${item.anh}"
                            alt="">

                  </div>

                  <div class="item-details">

                    <div class="item-info">

                      <h3>

                          ${item.ten}

                      </h3>

                      <p class="item-desc">

                        Món đặc sản Huế

                      </p>

                    </div>

                    <div class="item-actions">

                      <div class="quantity-control">

                        <a class="qty-btn minus"
                           href="${pageContext.request.contextPath}/cart?action=minus&id=${item.maSanPham}">

                          −

                        </a>

                        <span class="qty-value">

                            ${item.soLuong}

                        </span>

                        <a class="qty-btn plus"
                           href="${pageContext.request.contextPath}/cart?action=plus&id=${item.maSanPham}">

                          +

                        </a>

                      </div>

                      <div class="item-price">

                                                <span class="price-current">

                                                    ${item.thanhTien}đ

                                                </span>

                        <span class="price-unit">

                                                    ${item.gia}đ/phần

                                                </span>

                      </div>

                      <a class="btn-remove"
                         href="${pageContext.request.contextPath}/cart?action=remove&id=${item.maSanPham}">

                        ✕

                      </a>

                    </div>

                  </div>

                </div>

              </c:forEach>

              <a class="btn-continue"
                 href="${pageContext.request.contextPath}/products">

                ← Tiếp tục mua sắm

              </a>

            </c:otherwise>

          </c:choose>

        </div>

        <!-- ORDER SUMMARY -->

        <div class="order-summary">

          <div class="summary-card">

            <h3>

              Tóm Tắt Đơn Hàng

            </h3>

            <div class="summary-row">

                            <span>

                                Tạm tính (${tongSoLuong} món)

                            </span>

              <span>

                                ${tongTien}đ

                            </span>

            </div>

            <div class="summary-row">

                            <span>

                                Phí giao hàng

                            </span>

              <span>

                                ${phiShip}đ

                            </span>

            </div>

            <div class="summary-total">

                            <span>

                                Tổng cộng

                            </span>

              <span class="total-price">

                                ${thanhToan}đ

                            </span>

            </div>

            <c:choose>

              <c:when test="${empty cart}">

                <button class="btn-checkout"
                        disabled>

                  Giỏ hàng trống

                </button>

              </c:when>

              <c:otherwise>

                <a class="btn-checkout"
                   href="${pageContext.request.contextPath}/checkout">

                  Tiến Hành Thanh Toán

                </a>

              </c:otherwise>

            </c:choose>

          </div>

          <div class="delivery-card">

            <h4>

              Thông tin giao hàng

            </h4>

            <ul>

              <li>Giao trong 30–45 phút</li>

              <li>Đơn từ 300.000đ miễn phí ship</li>

              <li>Giữ nóng khi giao</li>

            </ul>

          </div>

        </div>

      </div>

    </div>

  </section>

</main>

<jsp:include page="../layouts/Footer.jsp"/>