<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %> <%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="../layouts/Header.jsp" />

<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Liên Hệ - Hương Vị Huế</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/lienhe.css">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600;700&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
</head>
<body>
  <main>
    <section class="hero">
      <div class="hero-overlay"></div>
      <div class="hero-content">
        <span class="badge badge-dark">Kết nối với chúng tôi</span>
        <h1>Liên Hệ <span class="text-dark">Hương Vị Huế</span></h1>
        <p>Chúng tôi luôn sẵn sàng lắng nghe và hỗ trợ bạn. Hãy liên hệ để được tư vấn về ẩm thực Huế hoặc đặt bàn cho trải nghiệm tuyệt vời nhất.</p>
      </div>
    </section>

    <section class="contact-info">
      <div class="container">
        <div class="info-grid">
          <div class="info-card">
            <div class="info-icon">
              <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M20 10c0 6-8 12-8 12s-8-6-8-12a8 8 0 0 1 16 0Z"/><circle cx="12" cy="10" r="3"/></svg>
            </div>
            <h3>Địa Chỉ</h3>
            <p>15 Lê Lợi, Phường Phú Hội</p>
            <p>TP. Huế, Thừa Thiên Huế</p>
          </div>

          <div class="info-card">
            <div class="info-icon">
              <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z"/></svg>
            </div>
            <h3>Điện Thoại</h3>
            <p>Hotline: <a href="tel:02343888888">0234 3 888 888</a></p>
            <p>Di động: <a href="tel:0905123456">0905 123 456</a></p>
          </div>

          <div class="info-card">
            <div class="info-icon">
              <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect width="20" height="16" x="2" y="4" rx="2"/><path d="m22 7-8.97 5.7a1.94 1.94 0 0 1-2.06 0L2 7"/></svg>
            </div>
            <h3>Email</h3>
            <p><a href="mailto:info@huongvihue.vn">info@huongvihue.vn</a></p>
            <p><a href="mailto:datban@huongvihue.vn">datban@huongvihue.vn</a></p>
          </div>

          <div class="info-card">
            <div class="info-icon">
              <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/></svg>
            </div>
            <h3>Giờ Mở Cửa</h3>
            <p>Thứ 2 - Chủ nhật</p>
            <p>06:00 - 22:00</p>
          </div>
        </div>
      </div>
    </section>

    <section class="contact-form-section">
      <div class="container">
        <div class="form-wrapper">
          <div class="form-header">
            <span class="badge badge-primary">Gửi tin nhắn</span>
            <h2>Để Lại Lời Nhắn</h2>
            <p>Điền thông tin bên dưới và chúng tôi sẽ phản hồi trong thời gian sớm nhất</p>
          </div>

          <form class="contact-form" action="${pageContext.request.contextPath}/contact" method="POST">
            <div class="form-row">
              <div class="form-group">
                <label for="name">Họ và tên <span class="required">*</span></label>
                <input type="text" id="name" name="name" placeholder="Nhập họ tên của bạn" required>
              </div>
              <div class="form-group">
                <label for="phone">Số điện thoại <span class="required">*</span></label>
                <input type="tel" id="phone" name="phone" placeholder="Nhập số điện thoại" required>
              </div>
            </div>

            <div class="form-group">
              <label for="email">Email</label>
              <input type="email" id="email" name="email" placeholder="Nhập địa chỉ email">
            </div>

            <div class="form-group">
              <label for="subject">Chủ đề</label>
              <select id="subject" name="subject">
                <option value="">-- Chọn chủ đề --</option>
                <option value="datban">Đặt bàn</option>
                <option value="tiec">Đặt tiệc / Sự kiện</option>
                <option value="tuvan">Tư vấn menu</option>
                <option value="hoptac">Hợp tác kinh doanh</option>
                <option value="phanhoi">Phản hồi dịch vụ</option>
                <option value="khac">Khác</option>
              </select>
            </div>

            <div class="form-group">
              <label for="message">Nội dung tin nhắn <span class="required">*</span></label>
              <textarea id="message" name="message" rows="5" placeholder="Nhập nội dung tin nhắn của bạn..." required></textarea>
            </div>

            <button type="submit" class="btn-submit">
              <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="m22 2-7 20-4-9-9-4Z"/><path d="M22 2 11 13"/></svg>
              Gửi tin nhắn
            </button>
          </form>
        </div>
      </div>
    </section>

    <section class="map-section">
      <div class="container">
        <div class="section-header">
          <span class="badge badge-primary">Vị trí</span>
          <h2>Tìm Đường Đến Chúng Tôi</h2>
          <p>Nằm ngay trung tâm thành phố Huế, dễ dàng di chuyển từ mọi hướng</p>
        </div>
        <div class="map-wrapper">
          <div class="map-placeholder">
            <img src="https://placehold.co/1200x450?text=Ban+Do+Vi+Tri" alt="Bản đồ vị trí Hương Vị Huế" style="width: 100%; height: auto; object-fit: cover;">
            <div class="map-overlay">
              <a href="https://maps.google.com" target="_blank" class="btn-map">
                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M20 10c0 6-8 12-8 12s-8-6-8-12a8 8 0 0 1 16 0Z"/><circle cx="12" cy="10" r="3"/></svg>
                Xem trên Google Maps
              </a>
            </div>
          </div>
        </div>
      </div>
    </section>

    <section class="faq-section">
      <div class="container">
        <div class="section-header">
          <span class="badge badge-primary">Hỗ trợ</span>
          <h2>Câu Hỏi Thường Gặp</h2>
          <p>Những thắc mắc phổ biến từ khách hàng</p>
        </div>

        <div class="faq-list">
          <div class="faq-item">
            <div class="faq-question">
              <h3>Làm thế nào để đặt bàn trước?</h3>
              <span class="faq-icon">+</span>
            </div>
            <div class="faq-answer">
              <p>Quý khách có thể đặt bàn qua số hotline 0234 3 888 888, gửi email đến datban@huongvihue.vn hoặc điền form liên hệ trên website. Chúng tôi sẽ xác nhận đặt bàn trong vòng 30 phút.</p>
            </div>
          </div>

          <div class="faq-item">
            <div class="faq-question">
              <h3>Nhà hàng có phục vụ tiệc cưới và sự kiện không?</h3>
              <span class="faq-icon">+</span>
            </div>
            <div class="faq-answer">
              <p>Có, chúng tôi nhận tổ chức tiệc cưới, sinh nhật, hội nghị và các sự kiện đặc biệt với sức chứa lên đến 200 khách. Vui lòng liên hệ trước ít nhất 1 tuần để được tư vấn menu phù hợp.</p>
            </div>
          </div>

          <div class="faq-item">
            <div class="faq-question">
              <h3>Có chỗ đậu xe không?</h3>
              <span class="faq-icon">+</span>
            </div>
            <div class="faq-answer">
              <p>Nhà hàng có bãi đậu xe miễn phí cho xe máy và ô tô ngay trong khuôn viên. Ngoài ra, cách nhà hàng 50m có bãi đậu xe công cộng cho những dịp đông khách.</p>
            </div>
          </div>

          <div class="faq-item">
            <div class="faq-question">
              <h3>Nhà hàng có menu chay không?</h3>
              <span class="faq-icon">+</span>
            </div>
            <div class="faq-answer">
              <p>Có, chúng tôi có menu chay đa dạng với hơn 30 món ăn chay truyền thống Huế. Huế nổi tiếng với ẩm thực chay tinh tế, và đây là một trong những thế mạnh của nhà hàng.</p>
            </div>
          </div>
        </div>
      </div>
    </section>

    <section class="cta-section">
      <div class="container">
        <div class="cta-content">
          <div class="cta-icon">
            <svg xmlns="http://www.w3.org/2000/svg" width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z"/></svg>
          </div>
          <h2>Cần Hỗ Trợ Ngay?</h2>
          <p>Gọi cho chúng tôi để được tư vấn trực tiếp và đặt bàn nhanh chóng</p>
          <a href="tel:02343888888" class="btn-call">
            <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z"/></svg>
            0234 3 888 888
          </a>
        </div>
      </div>
    </section>
  </main>

  <jsp:include page="../layouts/Footer.jsp" />
</body>
</html>