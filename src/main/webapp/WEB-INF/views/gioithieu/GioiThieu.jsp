<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<jsp:include page="../layouts/Header.jsp"/>
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/assets/css/gioithieu.css">

<main>

  <!-- Hero Section -->
  <section class="hero">
    <div class="hero-overlay"></div>

    <div class="hero-content">
      <span class="badge badge-dark">Về chúng tôi</span>

      <h1>
        Khám Phá
        <span class="text-accent">Tây Nguyên</span>
      </h1>

      <p>
        Khám phá vùng đất đại ngàn hùng vĩ, nơi những đồi cà phê xanh ngát, không gian văn hóa cồng chiêng và các sản vật trứ danh hòa quyện tạo nên bản sắc riêng của Tây Nguyên.
      </p>
    </div>
  </section>

  <!-- Intro -->
  <section class="intro-section">
    <div class="container">

      <div class="intro-grid">

        <div class="intro-content">

                    <span class="section-label">
                        Giới thiệu
                    </span>

          <h2>
            Tây Nguyên - Vùng Đất Đại Ngàn
          </h2>

          <p>
            Tây Nguyên là vùng đất của những cao nguyên bazan màu mỡ, những cánh rừng nguyên sinh bạt ngàn và nền văn hóa lâu đời của các dân tộc Ê Đê, Ba Na, Gia Rai, M'Nông...
          </p>

          <p>
            Từ những hạt cà phê Buôn Ma Thuột đậm đà, bò một nắng Krông Pa, mật ong rừng nguyên chất đến mắc ca, tiêu đen Gia Lai và muối kiến vàng độc đáo – mỗi sản vật đều mang hương vị đặc trưng của núi rừng Tây Nguyên.
          </p>

          <div class="intro-stats">

            <div class="stat-item">
              <span class="stat-number">5</span>
              <span class="stat-label">
                                Tỉnh thành Tây Nguyên
                            </span>
            </div>

            <div class="stat-item">
              <span class="stat-number">2005</span>
              <span class="stat-label">
                                Di sản UNESCO
                            </span>
            </div>

            <div class="stat-item">
              <span class="stat-number">100+</span>
              <span class="stat-label">
                                Đặc sản nổi tiếng
                            </span>
            </div>

          </div>

        </div>

        <div class="intro-image">

          <img
                  src="${pageContext.request.contextPath}/assets/images/gioithieu/taynguyen4.jpg"
                  alt="Tây Nguyên">

          <div class="image-accent"></div>

        </div>

      </div>

    </div>
  </section>

  <!-- Story -->
  <section class="story-section">

    <div class="container">

      <div class="story-header">

                <span class="section-label">
                    Câu chuyện của chúng tôi
                </span>

        <h2>
          Tinh Hoa Tây Nguyên -
          Kết Nối Giá Trị Đại Ngàn
        </h2>

        <p>
          Tây Nguyên Đại Ngàn ra đời với sứ mệnh kết nối người tiêu dùng với những sản vật chất lượng được nuôi dưỡng từ đất đỏ bazan và bàn tay của người dân bản địa.
        </p>

      </div>

      <div class="story-timeline">

        <div class="timeline-item">
          <div class="timeline-year">2024</div>

          <div class="timeline-content">
            <h3>Khởi Nguồn Ý Tưởng</h3>

            <p>
              Hình thành dự án quảng bá đặc sản Tây Nguyên
              nhằm kết nối người tiêu dùng với các sản phẩm
              chất lượng từ vùng đất đại ngàn.
            </p>
          </div>
        </div>

        <div class="timeline-item">
          <div class="timeline-year">2025</div>

          <div class="timeline-content">
            <h3>Mở Rộng Nguồn Cung</h3>

            <p>
              Hợp tác cùng các hộ sản xuất tại Đắk Lắk,
              Gia Lai, Kon Tum, Đắk Nông và Lâm Đồng.
            </p>
          </div>
        </div>

        <div class="timeline-item">
          <div class="timeline-year">2026</div>

          <div class="timeline-content">
            <h3>Phát Triển Thương Hiệu</h3>

            <p>
              Xây dựng nền tảng trực tuyến giúp khách hàng
              dễ dàng tiếp cận các đặc sản nổi tiếng của Tây Nguyên.
            </p>
          </div>
        </div>

      </div>

    </div>

  </section>

  <!-- CTA -->
  <section class="cta-section">

    <div class="container">

      <div class="cta-content">

                <span class="badge badge-dark">
                    Trải nghiệm ngay
                </span>

        <h2>
          Mang Hương Vị
          <span class="text-accent">
                        Đại Ngàn Về Nhà
                    </span>
          ?
        </h2>

        <p>
          Thưởng thức những sản vật đặc trưng của Tây Nguyên và cảm nhận tinh hoa núi rừng trong từng sản phẩm.
        </p>

        <div class="cta-buttons">

          <a href="${pageContext.request.contextPath}/products"
             class="btn btn-primary">
            Khám Phá Đặc Sản
          </a>

          <a href="${pageContext.request.contextPath}/contact"
             class="btn btn-secondary">
            Liên Hệ
          </a>

        </div>

      </div>

    </div>

  </section>

</main>

<jsp:include page="../layouts/Footer.jsp"/>