<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:include page="../layouts/Header.jsp" />

<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Đăng ký - Ẩm Thực Việt</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/register.css">
</head>
<body>
  <main class="register-page">
    <div class="register-background">
      <img
        src="${pageContext.request.contextPath}/assets/images/dangky/hue-mong-mo.jpg"
        alt="Ẩm thực Việt Nam"
        class="register-background-image"
      />
      <div class="register-background-overlay"></div>
    </div>

    <div class="register-content">
      <div class="register-branding">
        <div class="register-branding-content">
          <h1 class="register-title">
            Huế Kinh Đô  <br>
            <span class="register-title-accent">Ẩm thực Việt</span>
          </h1>
          <p class="register-description">
            Nơi hội tụ những tinh hoa ẩm thực truyền thống và hiện đại. Đăng ký ngay để khám phá những món ăn độc đáo và chia sẻ đam mê nấu ăn của bạn.
          </p>

          <div class="register-badges">
            <span class="register-badge">Nét Xưa</span>
            <span class="register-badge">Vị Nay</span>
            <span class="register-badge">Hương Vị Hoàng Gia</span>
          </div>
        </div>

        <div class="register-food-images">
          <div class="register-food-image-wrapper">
            <img src="${pageContext.request.contextPath}/assets/images/dangky/bun-bo-hue.jpeg" alt="bún " class="register-food-image" />
          </div>
          <div class="register-food-image-wrapper">
            <img src="${pageContext.request.contextPath}/assets/images/dangky/keo-me-xung-hue.jpg" alt=",mè xửng" class="register-food-image" />
          </div>
          <div class="register-food-image-wrapper">
            <img src="${pageContext.request.contextPath}/assets/images/dangky/trasen.jpg" alt="Trà sen" class="register-food-image" />
          </div>
        </div>
      </div>

      <div class="register-form-section">
        <div class="form-card">
          <div class="form-header">
            <div class="form-icon-wrapper">
              <svg class="form-icon" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <path d="M17 21a1 1 0 0 0 1-1v-5.35c0-.457.316-.844.727-1.041a4 4 0 0 0-2.134-7.589 5 5 0 0 0-9.186 0 4 4 0 0 0-2.134 7.588c.411.198.727.585.727 1.041V20a1 1 0 0 0 1 1Z"/>
                <path d="M6 17h12"/>
              </svg>
            </div>
            <h2 class="form-title">Đăng ký tài khoản</h2>
            <p class="form-subtitle">Khám phá ẩm thực cố đô</p>
          </div>

          <form id="registerForm" class="form-body" action="${pageContext.request.contextPath}/register" method="POST">

            <div class="form-field">
              <label for="tenDangNhap" class="form-label">Tên đăng nhập (Họ và tên)</label>
              <div class="form-input-wrapper">
                <svg class="form-input-icon" xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                  <path d="M19 21v-2a4 4 0 0 0-4-4H9a4 4 0 0 0-4 4v2"/>
                  <circle cx="12" cy="7" r="4"/>
                </svg>
                <input
                  id="tenDangNhap"
                  name="tenDangNhap"
                  type="text"
                  placeholder="Nguyễn Văn A"
                  class="form-input"
                  required
                />
              </div>
            </div>

            <div class="form-field">
              <label for="email" class="form-label">Email</label>
              <div class="form-input-wrapper">
                <svg class="form-input-icon" xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                  <rect width="20" height="16" x="2" y="4" rx="2"/>
                  <path d="m22 7-8.97 5.7a1.94 1.94 0 0 1-2.06 0L2 7"/>
                </svg>
                <input
                  id="email"
                  name="email"
                  type="email"
                  placeholder="example@email.com"
                  class="form-input"
                  required
                />
              </div>
            </div>

            <div class="form-field">
              <label for="matKhau" class="form-label">Mật khẩu</label>
              <div class="form-input-wrapper">
                <svg class="form-input-icon" xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                  <rect width="18" height="11" x="3" y="11" rx="2" ry="2"/>
                  <path d="M7 11V7a5 5 0 0 1 10 0v4"/>
                </svg>
                <input
                  id="matKhau"
                  name="matKhau"
                  type="password"
                  placeholder="••••••••"
                  class="form-input form-input-password"
                  required
                />
                <button type="button" id="togglePassword" class="form-password-toggle">
                  <svg class="eye-icon" xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M2 12s3-7 10-7 10 7 10 7-3 7-10 7-10-7-10-7Z"/>
                    <circle cx="12" cy="12" r="3"/>
                  </svg>
                  <svg class="eye-off-icon hidden" xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M9.88 9.88a3 3 0 1 0 4.24 4.24"/>
                    <path d="M10.73 5.08A10.43 10.43 0 0 1 12 5c7 0 10 7 10 7a13.16 13.16 0 0 1-1.67 2.68"/>
                    <path d="M6.61 6.61A13.526 13.526 0 0 0 2 12s3 7 10 7a9.74 9.74 0 0 0 5.39-1.61"/>
                    <line x1="2" x2="22" y1="2" y2="22"/>
                  </svg>
                </button>
              </div>
            </div>

            <div class="form-field">
              <label for="soDienThoai" class="form-label">Số điện thoại</label>
              <div class="form-input-wrapper">
                <svg class="form-input-icon" xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                  <path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z"/>
                </svg>
                <input
                  id="soDienThoai"
                  name="soDienThoai"
                  type="tel"
                  placeholder="0901 234 567"
                  class="form-input"
                  required
                />
              </div>
            </div>

            <div class="form-field">
              <label for="diaChi" class="form-label">Địa chỉ</label>
              <div class="form-input-wrapper">
                <svg class="form-input-icon" xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                  <path d="M20 10c0 6-8 12-8 12s-8-6-8-12a8 8 0 0 1 16 0Z"/>
                  <circle cx="12" cy="10" r="3"/>
                </svg>
                <input
                  id="diaChi"
                  name="diaChi"
                  type="text"
                  placeholder="123 Đường ABC, Quận 1, TP.HCM"
                  class="form-input"
                  required
                />
              </div>
            </div>

            <c:if test="${not empty errorMessage}">
                <div style="color: red; margin-bottom: 15px; text-align: center;">
                    ${errorMessage}
                </div>
            </c:if>

            <button type="submit" class="form-submit-button">
              Đăng ký ngay
            </button>

            <p class="form-login-text">
              Đã có tài khoản?
              <a href="${pageContext.request.contextPath}/login" class="form-login-link">Đăng nhập</a>
            </p>
          </form>
        </div>
      </div>
    </div>

    <div class="register-mobile-logo">
      <h2 class="register-mobile-logo-text">Ẩm Thực Việt</h2>
    </div>
  </main>

  <script>
    // Toggle password visibility
    const togglePassword = document.getElementById('togglePassword');
    const passwordInput = document.getElementById('matKhau');
    const eyeIcon = togglePassword.querySelector('.eye-icon');
    const eyeOffIcon = togglePassword.querySelector('.eye-off-icon');

    togglePassword.addEventListener('click', function() {
      const type = passwordInput.getAttribute('type') === 'password' ? 'text' : 'password';
      passwordInput.setAttribute('type', type);
      eyeIcon.classList.toggle('hidden');
      eyeOffIcon.classList.toggle('hidden');
    });
  </script>

  <jsp:include page="../layouts/Footer.jsp" />
</body>
</html>