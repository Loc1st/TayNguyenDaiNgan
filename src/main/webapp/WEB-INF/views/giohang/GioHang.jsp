<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %> <%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="../layouts/Header.jsp" />

<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Giỏ Hàng - Hương Vị Huế</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/giohang.css">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600;700&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
</head>
<body>
  <main>
    <section class="hero">
      <div class="hero-overlay"></div>
      <div class="hero-content">
        <span class="badge badge-dark">Đặt hàng online</span>
        <h1>Giỏ Hàng <span class="text-accent">Của Bạn</span></h1>
        <p>Kiểm tra đơn hàng và tiến hành thanh toán để thưởng thức ẩm thực Huế tại nhà</p>
      </div>
    </section>

    <section class="cart-section">
      <div class="container">
        <div class="cart-layout">
          <div class="cart-items">
            <div class="cart-header">
              <h2>Sản phẩm trong giỏ <span class="item-count">(4 món)</span></h2>
              <button class="btn-clear">
                <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 6h18"/><path d="M19 6v14c0 1-1 2-2 2H7c-1 0-2-1-2-2V6"/><path d="M8 6V4c0-1 1-2 2-2h4c1 0 2 1 2 2v2"/></svg>
                Xóa tất cả
              </button>
            </div>

            <div class="cart-item">
              <div class="item-image">
                <img src="${pageContext.request.contextPath}/assets/images/sanpham/bunbohue.jpg?height=120&width=120" alt="Bún bò Huế">
              </div>
              <div class="item-details">
                <div class="item-info">
                  <h3>Bún Bò Huế Đặc Biệt</h3>
                  <p class="item-desc">Bún bò truyền thống, đầy đủ chả, giò, thịt bò</p>
                  <span class="item-note">Ghi chú: Ít cay, thêm rau</span>
                </div>
                <div class="item-actions">
                  <div class="quantity-control">
                    <button class="qty-btn minus">-</button>
                    <span class="qty-value">2</span>
                    <button class="qty-btn plus">+</button>
                  </div>
                  <div class="item-price">
                    <span class="price-current">140.000đ</span>
                    <span class="price-unit">70.000đ/phần</span>
                  </div>
                  <button class="btn-remove">
                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 6h18"/><path d="M19 6v14c0 1-1 2-2 2H7c-1 0-2-1-2-2V6"/><path d="M8 6V4c0-1 1-2 2-2h4c1 0 2 1 2 2v2"/></svg>
                  </button>
                </div>
              </div>
            </div>

            <div class="cart-item">
              <div class="item-image">
                <img src="${pageContext.request.contextPath}/assets/images/sanpham/banhbeohue.jpg?height=120&width=120" alt="Bánh bèo">
              </div>
              <div class="item-details">
                <div class="item-info">
                  <h3>Bánh Bèo Chén</h3>
                  <p class="item-desc">10 chén bánh bèo với tôm chấy, mỡ hành</p>
                </div>
                <div class="item-actions">
                  <div class="quantity-control">
                    <button class="qty-btn minus">-</button>
                    <span class="qty-value">1</span>
                    <button class="qty-btn plus">+</button>
                  </div>
                  <div class="item-price">
                    <span class="price-current">45.000đ</span>
                    <span class="price-unit">45.000đ/phần</span>
                  </div>
                  <button class="btn-remove">
                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 6h18"/><path d="M19 6v14c0 1-1 2-2 2H7c-1 0-2-1-2-2V6"/><path d="M8 6V4c0-1 1-2 2-2h4c1 0 2 1 2 2v2"/></svg>
                  </button>
                </div>
              </div>
            </div>

            <div class="cart-item">
              <div class="item-image">
                <img src="${pageContext.request.contextPath}/assets/images/sanpham/comhenhue.jpg?height=120&width=120" alt="Cơm hến">
              </div>
              <div class="item-details">
                <div class="item-info">
                  <h3>Cơm Hến Huế</h3>
                  <p class="item-desc">Cơm nguội trộn hến, rau sống, đậu phộng</p>
                  <span class="item-note">Ghi chú: Không hành</span>
                </div>
                <div class="item-actions">
                  <div class="quantity-control">
                    <button class="qty-btn minus">-</button>
                    <span class="qty-value">1</span>
                    <button class="qty-btn plus">+</button>
                  </div>
                  <div class="item-price">
                    <span class="price-current">35.000đ</span>
                    <span class="price-unit">35.000đ/phần</span>
                  </div>
                  <button class="btn-remove">
                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 6h18"/><path d="M19 6v14c0 1-1 2-2 2H7c-1 0-2-1-2-2V6"/><path d="M8 6V4c0-1 1-2 2-2h4c1 0 2 1 2 2v2"/></svg>
                  </button>
                </div>
              </div>
            </div>

            <div class="cart-item">
              <div class="item-image">
                <img src="${pageContext.request.contextPath}/assets/images/sanpham/chehue.jpg?height=120&width=120" alt="Chè Huế">
              </div>
              <div class="item-details">
                <div class="item-info">
                  <h3>Chè Huế Thập Cẩm</h3>
                  <p class="item-desc">Chè đậu xanh, đậu đỏ, hạt sen, trân châu</p>
                </div>
                <div class="item-actions">
                  <div class="quantity-control">
                    <button class="qty-btn minus">-</button>
                    <span class="qty-value">2</span>
                    <button class="qty-btn plus">+</button>
                  </div>
                  <div class="item-price">
                    <span class="price-current">50.000đ</span>
                    <span class="price-unit">25.000đ/phần</span>
                  </div>
                  <button class="btn-remove">
                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 6h18"/><path d="M19 6v14c0 1-1 2-2 2H7c-1 0-2-1-2-2V6"/><path d="M8 6V4c0-1 1-2 2-2h4c1 0 2 1 2 2v2"/></svg>
                  </button>
                </div>
              </div>
            </div>

            <a href="${pageContext.request.contextPath}/products" class="btn-continue">
              <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="m15 18-6-6 6-6"/></svg>
              Tiếp tục mua sắm
            </a>
          </div>

          <div class="order-summary">
            <div class="summary-card">
              <h3>Tóm Tắt Đơn Hàng</h3>

              <div class="summary-row">
                <span>Tạm tính (6 món)</span>
                <span>270.000đ</span>
              </div>
              <div class="summary-row">
                <span>Phí giao hàng</span>
                <span>25.000đ</span>
              </div>
              <div class="summary-row discount">
                <span>Giảm giá</span>
                <span>-20.000đ</span>
              </div>

              <div class="promo-code">
                <input type="text" placeholder="Nhập mã giảm giá">
                <button class="btn-apply">Áp dụng</button>
              </div>

              <div class="summary-total">
                <span>Tổng cộng</span>
                <span class="total-price">275.000đ</span>
              </div>

              <button class="btn-checkout">
                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M5 12h14"/><path d="m12 5 7 7-7 7"/></svg>
                Tiến Hành Thanh Toán
              </button>

              <div class="payment-methods">
                <p>Chấp nhận thanh toán</p>
                <div class="payment-icons">
                  <span class="payment-icon">💳</span>
                  <span class="payment-icon">🏦</span>
                  <span class="payment-icon">💵</span>
                </div>
              </div>
            </div>

            <div class="delivery-card">
              <h4>
                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M13 17H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2v8"/><path d="M21 21v-6a2 2 0 0 0-2-2h-1"/><path d="M13 21v-6a2 2 0 0 1 2-2h1"/><path d="M3 10h18"/></svg>
                Thông tin giao hàng
              </h4>
              <ul>
                <li>Giao hàng trong vòng 30-45 phút</li>
                <li>Miễn phí ship đơn từ 300.000đ</li>
                <li>Đóng gói cẩn thận, giữ nóng</li>
              </ul>
            </div>
          </div>
        </div>
      </div>
    </section>

    <section class="recommended-section">
      <div class="container">
        <div class="section-header">
          <span class="badge badge-primary">Gợi ý cho bạn</span>
          <h2>Có Thể Bạn Sẽ Thích</h2>
          <p>Những món ăn được yêu thích nhất tại Hương Vị Huế</p>
        </div>

        <div class="recommended-grid">
          <div class="recommend-card">
            <div class="recommend-image">
              <img src="${pageContext.request.contextPath}/assets/images/sanpham/banhnamhue.jpg?height=200&width=280" alt="Bánh nậm">
              <button class="btn-add-cart">
                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="8" cy="21" r="1"/><circle cx="19" cy="21" r="1"/><path d="M2.05 2.05h2l2.66 12.42a2 2 0 0 0 2 1.58h9.78a2 2 0 0 0 1.95-1.57l1.65-7.43H5.12"/></svg>
              </button>
            </div>
            <div class="recommend-info">
              <h4>Bánh Nậm</h4>
              <p>Bánh nậm gói lá chuối, nhân tôm</p>
              <span class="recommend-price">40.000đ</span>
            </div>
          </div>

          <div class="recommend-card">
            <div class="recommend-image">
              <img src="${pageContext.request.contextPath}/assets/images/sanpham/nemluihue.jpg?height=200&width=280" alt="Nem lụi">
              <button class="btn-add-cart">
                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="8" cy="21" r="1"/><circle cx="19" cy="21" r="1"/><path d="M2.05 2.05h2l2.66 12.42a2 2 0 0 0 2 1.58h9.78a2 2 0 0 0 1.95-1.57l1.65-7.43H5.12"/></svg>
              </button>
            </div>
            <div class="recommend-info">
              <h4>Nem Lụi Huế</h4>
              <p>Nem nướng xiên que, chấm mắm nêm</p>
              <span class="recommend-price">55.000đ</span>
            </div>
          </div>

          <div class="recommend-card">
            <div class="recommend-image">
              <img src="${pageContext.request.contextPath}/assets/images/sanpham/banhlochue.jpg?height=200&width=280" alt="Bánh lọc">
              <button class="btn-add-cart">
                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="8" cy="21" r="1"/><circle cx="19" cy="21" r="1"/><path d="M2.05 2.05h2l2.66 12.42a2 2 0 0 0 2 1.58h9.78a2 2 0 0 0 1.95-1.57l1.65-7.43H5.12"/></svg>
              </button>
            </div>
            <div class="recommend-info">
              <h4>Bánh Lọc Gói</h4>
              <p>Bánh bột lọc trong, nhân tôm thịt</p>
              <span class="recommend-price">45.000đ</span>
            </div>
          </div>

          <div class="recommend-card">
            <div class="recommend-image">
              <img src="${pageContext.request.contextPath}/assets/images/sanpham/trasenhue.jpg?height=200&width=280" alt="Trà sen">
              <button class="btn-add-cart">
                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="8" cy="21" r="1"/><circle cx="19" cy="21" r="1"/><path d="M2.05 2.05h2l2.66 12.42a2 2 0 0 0 2 1.58h9.78a2 2 0 0 0 1.95-1.57l1.65-7.43H5.12"/></svg>
              </button>
            </div>
            <div class="recommend-info">
              <h4>Trà Sen Huế</h4>
              <p>Trà ướp hương sen Tịnh Tâm</p>
              <span class="recommend-price">30.000đ</span>
            </div>
          </div>
        </div>
      </div>
    </section>

    <section class="trust-section">
      <div class="container">
        <div class="trust-grid">
          <div class="trust-item">
            <div class="trust-icon">
              <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12.22 2h-.44a2 2 0 0 0-2 2v.18a2 2 0 0 1-1 1.73l-.43.25a2 2 0 0 1-2 0l-.15-.08a2 2 0 0 0-2.73.73l-.22.38a2 2 0 0 0 .73 2.73l.15.1a2 2 0 0 1 1 1.72v.51a2 2 0 0 1-1 1.74l-.15.09a2 2 0 0 0-.73 2.73l.22.38a2 2 0 0 0 2.73.73l.15-.08a2 2 0 0 1 2 0l.43.25a2 2 0 0 1 1 1.73V20a2 2 0 0 0 2 2h.44a2 2 0 0 0 2-2v-.18a2 2 0 0 1 1-1.73l.43-.25a2 2 0 0 1 2 0l.15.08a2 2 0 0 0 2.73-.73l.22-.39a2 2 0 0 0-.73-2.73l-.15-.08a2 2 0 0 1-1-1.74v-.5a2 2 0 0 1 1-1.74l.15-.09a2 2 0 0 0 .73-2.73l-.22-.38a2 2 0 0 0-2.73-.73l-.15.08a2 2 0 0 1-2 0l-.43-.25a2 2 0 0 1-1-1.73V4a2 2 0 0 0-2-2z"/><circle cx="12" cy="12" r="3"/></svg>
            </div>
            <h4>Chất Lượng Đảm Bảo</h4>
            <p>Nguyên liệu tươi ngon, chế biến theo công thức truyền thống</p>
          </div>
          <div class="trust-item">
            <div class="trust-icon">
              <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M19 14c1.49-1.46 3-3.21 3-5.5A5.5 5.5 0 0 0 16.5 3c-1.76 0-3 .5-4.5 2-1.5-1.5-2.74-2-4.5-2A5.5 5.5 0 0 0 2 8.5c0 2.3 1.5 4.05 3 5.5l7 7Z"/></svg>
            </div>
            <h4>Giao Hàng Tận Tâm</h4>
            <p>Đóng gói cẩn thận, giao nhanh trong 30-45 phút</p>
          </div>
          <div class="trust-item">
            <div class="trust-icon">
              <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10"/></svg>
            </div>
            <h4>Thanh Toán An Toàn</h4>
            <p>Nhiều hình thức thanh toán, bảo mật tuyệt đối</p>
          </div>
          <div class="trust-item">
            <div class="trust-icon">
              <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z"/></svg>
            </div>
            <h4>Hỗ Trợ 24/7</h4>
            <p>Đội ngũ chăm sóc khách hàng luôn sẵn sàng hỗ trợ</p>
          </div>
        </div>
      </div>
    </section>
  </main>

  <jsp:include page="../layouts/Footer.jsp" />
</body>
</html>