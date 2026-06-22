<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="../layouts/Header.jsp" />

<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Đăng nhập - Ẩm Thực Việt</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/dangnhap.css">
</head>
<body>
  <main class="register-page">
    <div class="register-background">
      <img
        src="${pageContext.request.contextPath}/assets/images/dangnhap/hue-mong-mo.jpg"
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
            <span class="register-title-accent">Ẩm Thực Việt</span>
          </h1>
          <p class="register-description">
            Nơi hội tụ những tinh hoa ẩm thực truyền thống và hiện đại. Đăng nhập ngay để khám phá những món ăn độc đáo và chia sẻ đam mê nấu ăn của bạn.
          </p>

          <div class="register-badges">
            <span class="register-badge">Nét Xưa</span>
            <span class="register-badge">Vị Nay</span>
            <span class="register-badge">Hương Vị Hoàng Gia</span>
          </div>
        </div>

        <div class="register-food-images">
          <div class="register-food-image-wrapper">
            <img src="${pageContext.request.contextPath}/assets/images/dangnhap/bun-bo-hue.jpeg" alt="Bún" class="register-food-image" />
          </div>
          <div class="register-food-image-wrapper">
            <img src="${pageContext.request.contextPath}/assets/images/dangnhap/keo-me-xung-hue.jpg" alt="mè xửng" class="register-food-image" />
          </div>
          <div class="register-food-image-wrapper">
            <img src="${pageContext.request.contextPath}/assets/images/dangnhap/trasen.jpg" alt="Trà sen" class="register-food-image" />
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
            <h2 class="form-title">Đăng nhập tài khoản</h2>
            <p class="form-subtitle">Khám phá ẩm thực cố đô</p>
          </div>

          <form id="loginForm" class="form-body" action="${pageContext.request.contextPath}/login" method="POST">

            <div class="form-field">
              <label for="tenDangNhap" class="form-label">Tên đăng nhập / Email</label>
              <div class="form-input-wrapper">
                <svg class="form-input-icon" xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                  <rect width="20" height="16" x="2" y="4" rx="2"/>
                  <path d="m22 7-8.97 5.7a1.94 1.94 0 0 1-2.06 0L2 7"/>
                </svg>
                <input
                  id="tenDangNhap"
                  name="tenDangNhap"
                  type="text"
                  placeholder="Nhập tên đăng nhập hoặc email"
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

            <c:if test="${not empty errorMessage}">
                <div style="color: #dc3545; font-size: 14px; margin-bottom: 15px; text-align: center; font-weight: 500;">
                    ${errorMessage}
                </div>
            </c:if>

            <c:if test="${not empty successMessage}">
                <div style="color: #28a745; font-size: 14px; margin-bottom: 15px; text-align: center; font-weight: 500;">
                    ${successMessage}
                </div>
            </c:if>

            <button type="submit" class="form-submit-button">
              Đăng nhập
            </button>

            <p class="form-login-text">
              Chưa có tài khoản?
              <a href="${pageContext.request.contextPath}/register" class="form-login-link">Đăng ký</a>
            </p>
          </form>
        </div>
      </div>
    </div>

    <div class="register-mobile-logo">
      <h2 class="register-mobile-logo-text">Ẩm Thực Cố Đô</h2>
    </div>
  </main>

  <script>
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