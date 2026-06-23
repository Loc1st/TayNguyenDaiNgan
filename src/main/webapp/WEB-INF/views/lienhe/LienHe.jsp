<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="../layouts/Header.jsp"/>
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/assets/css/lienhe.css">

<main>

  <!-- Hero Section -->
  <section class="hero">
    <div class="hero-overlay"></div>
    <div class="hero-content">
      <span class="badge badge-dark">Kết nối với chúng tôi</span>
      <h1>Liên Hệ <span class="text-dark">Hương Vị Huế</span></h1>
      <p>
        Chúng tôi luôn sẵn sàng lắng nghe và hỗ trợ bạn.
        Hãy liên hệ để được tư vấn về ẩm thực Huế hoặc đặt bàn.
      </p>
    </div>
  </section>

  <!-- Contact Info -->
  <section class="contact-info">
    <div class="container">
      <div class="info-grid">

        <div class="info-card">
          <div class="info-icon">📍</div>
          <h3>Địa Chỉ</h3>
          <p>15 Lê Lợi, Phường Phú Hội</p>
          <p>TP. Huế, Thừa Thiên Huế</p>
        </div>

        <div class="info-card">
          <div class="info-icon">📞</div>
          <h3>Điện Thoại</h3>
          <p>0234 3 888 888</p>
          <p>0905 123 456</p>
        </div>

        <div class="info-card">
          <div class="info-icon">✉</div>
          <h3>Email</h3>
          <p>info@huongvihue.vn</p>
          <p>datban@huongvihue.vn</p>
        </div>

        <div class="info-card">
          <div class="info-icon">⏰</div>
          <h3>Giờ Mở Cửa</h3>
          <p>06:00 – 22:00</p>
        </div>

      </div>
    </div>
  </section>

  <!-- Contact Form -->
  <section class="contact-form-section">
    <div class="container">
      <div class="form-wrapper">

        <div class="form-header">
          <span class="badge badge-primary">Gửi tin nhắn</span>
          <h2>Để Lại Lời Nhắn</h2>
          <p>Chúng tôi sẽ phản hồi trong thời gian sớm nhất</p>
        </div>

        <!-- Success Message -->
        <c:if test="${param.success == '1'}">
          <p style="color: green; font-weight: 600; margin-bottom: 1rem;">
            ✔ Gửi liên hệ thành công! Cảm ơn bạn đã liên hệ.
          </p>
        </c:if>

        <!-- Error Message -->
        <c:if test="${not empty error}">
          <p style="color: red; font-weight: 600; margin-bottom: 1rem;">
              ${error}
          </p>
        </c:if>

        <form class="contact-form"
              action="${pageContext.request.contextPath}/contact"
              method="post">

          <div class="form-row">

            <div class="form-group">
              <label>Họ và tên *</label>
              <input type="text"
                     name="name"
                     required>
            </div>

            <div class="form-group">
              <label>Số điện thoại *</label>
              <input type="tel"
                     name="phone"
                     required>
            </div>

          </div>

          <div class="form-group">
            <label>Email</label>
            <input type="email"
                   name="email">
          </div>

          <div class="form-group">
            <label>Chủ đề</label>

            <select name="subject">

              <option value="">-- Chọn chủ đề --</option>
              <option value="Đặt bàn">Đặt bàn</option>
              <option value="Sự kiện">Đặt tiệc / Sự kiện</option>
              <option value="Tư vấn">Tư vấn menu</option>
              <option value="Phản hồi">Phản hồi dịch vụ</option>
              <option value="Khác">Khác</option>

            </select>

          </div>

          <div class="form-group">
            <label>Nội dung *</label>

            <textarea name="message"
                      rows="5"
                      required></textarea>

          </div>

          <button type="submit"
                  class="btn-submit">

            Gửi tin nhắn

          </button>

        </form>

      </div>
    </div>
  </section>

</main>

<jsp:include page="../layouts/Footer.jsp"/>