<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %> <%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="../layouts/Header.jsp" />

<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Hương Vị Huế - Di sản Ẩm thực Cố đô</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/quangba.css">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600;700&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
</head>
<body>
  <main>
    <section class="hero">
      <div class="hero-overlay"></div>
      <div class="hero-content">
        <span class="badge badge-secondary">Di sản Ẩm thực Cố đô</span>
        <h1>Hương Vị <span class="text-gold">Huế</span></h1>
        <p>Khám phá nền ẩm thực cung đình tinh tế, nơi mỗi món ăn là một tác phẩm nghệ thuật được chắt lọc từ hàng trăm năm lịch sử và văn hóa đất Thần Kinh.</p>
      </div>
      <div class="scroll-indicator">
        <div class="scroll-mouse">
          <div class="scroll-dot"></div>
        </div>
      </div>
    </section>

    <section class="features">
      <div class="container">
        <div class="features-grid">
          <div class="feature-card">
            <div class="feature-icon">
              <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M17 21a1 1 0 0 0 1-1v-5.35c0-.457.316-.844.727-1.041a4 4 0 0 0-2.134-7.589 5 5 0 0 0-9.186 0 4 4 0 0 0-2.134 7.588c.411.198.727.585.727 1.041V20a1 1 0 0 0 1 1Z"/><path d="M6 17h12"/></svg>
            </div>
            <h3>Công Thức Cung Đình</h3>
            <p>Lưu giữ hương vị hoàng gia từ thời nhà Nguyễn</p>
          </div>
          <div class="feature-card">
            <div class="feature-icon">
              <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 2v7c0 1.1.9 2 2 2h4a2 2 0 0 0 2-2V2"/><path d="M7 2v20"/><path d="M21 15V2a5 5 0 0 0-5 5v6c0 1.1.9 2 2 2h3Zm0 0v7"/></svg>
            </div>
            <h3>Nguyên Liệu Tươi Ngon</h3>
            <p>Chọn lọc kỹ càng từ các vùng nguyên liệu địa phương</p>
          </div>
          <div class="feature-card">
            <div class="feature-icon">
              <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M19 14c1.49-1.46 3-3.21 3-5.5A5.5 5.5 0 0 0 16.5 3c-1.76 0-3 .5-4.5 2-1.5-1.5-2.74-2-4.5-2A5.5 5.5 0 0 0 2 8.5c0 2.3 1.5 4.05 3 5.5l7 7Z"/></svg>
            </div>
            <h3>Tâm Huyết Người Huế</h3>
            <p>Mỗi món ăn là một câu chuyện văn hóa đất Cố đô</p>
          </div>
        </div>
      </div>
    </section>

    <section class="introduction">
      <div class="container">
        <div class="intro-grid">
          <div class="intro-images">
            <div class="intro-main-image">
              <img src="${pageContext.request.contextPath}/assets/images/quangba/amthuccungdinh.jpg" alt="Ẩm thực cung đình Huế">
            </div>
            <div class="intro-small-image">
              <img src="${pageContext.request.contextPath}/assets/images/quangba/daubep.png" alt="Đầu bếp Huế">
            </div>
          </div>
          <div class="intro-content">
            <span class="badge badge-primary">Về Ẩm Thực Huế</span>
            <h2>Tinh Hoa Ẩm Thực Cung Đình</h2>
            <p>Ẩm thực Huế không chỉ là những món ăn, mà là cả một di sản văn hóa được lưu truyền qua nhiều thế hệ. Từ những bữa ngự thiện trong hoàng cung đến những món ăn dân dã bên bờ sông Hương, mỗi hương vị đều mang đậm bản sắc đất Cố đô.</p>
            <p>Với triết lý "ăn bằng mắt trước, ăn bằng miệng sau", người Huế đặc biệt coi trọng sự tinh tế trong cách trình bày, sự cân bằng giữa các vị chua, cay, mặn, ngọt, và sự hài hòa của màu sắc.</p>
            <div class="stats">
              <div class="stat">
                <span class="stat-number">200+</span>
                <span class="stat-label">Món ăn đặc sản</span>
              </div>
              <div class="stat">
                <span class="stat-number">400</span>
                <span class="stat-label">Năm lịch sử</span>
              </div>
              <div class="stat">
                <span class="stat-number">UNESCO</span>
                <span class="stat-label">Di sản thế giới</span>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <section class="dishes">
      <div class="container">
        <div class="section-header">
          <span class="badge badge-secondary">Khám Phá</span>
          <h2>Đặc Sản Xứ Huế</h2>
          <p>Những món ăn tiêu biểu nhất của nền ẩm thực cố đô, mỗi món đều mang một câu chuyện riêng về lịch sử và văn hóa</p>
        </div>
        <div class="dishes-grid">
          <div class="dish-card highlight">
            <div class="dish-image">
              <img src="${pageContext.request.contextPath}/assets/images/quangba/bun-bo-hue.jpeg" alt="Bún Bò Huế">
              <span class="dish-badge">Nổi tiếng nhất</span>
            </div>
            <div class="dish-content">
              <div class="dish-header">
                <h3>Bún Bò Huế</h3>
                <span class="origin-badge">Ra đời từ thế kỷ 19</span>
              </div>
              <p>Món bún nổi tiếng với nước dùng đậm đà từ xương bò, sả và mắm ruốc. Hương vị cay nồng đặc trưng đã làm nên thương hiệu ẩm thực Huế trên toàn thế giới.</p>
            </div>
          </div>
          <div class="dish-card">
            <div class="dish-image">
              <img src="${pageContext.request.contextPath}/assets/images/quangba/comhen.jpg" alt="Cơm Hến">
            </div>
            <div class="dish-content">
              <div class="dish-header">
                <h3>Cơm Hến</h3>
                <span class="origin-badge">Đặc sản dân gian</span>
              </div>
              <p>Cơm nguội trộn với hến xào, đậu phộng, tóp mỡ, rau thơm và nước mắm ớt. Món ăn bình dị của người dân ven sông Hương.</p>
            </div>
          </div>
          <div class="dish-card">
            <div class="dish-image">
              <img src="${pageContext.request.contextPath}/assets/images/quangba/banhbeohue.jpg" alt="Bánh Bèo">
            </div>
            <div class="dish-content">
              <div class="dish-header">
                <h3>Bánh Bèo</h3>
                <span class="origin-badge">Món ăn cung đình</span>
              </div>
              <p>Bánh bột gạo mỏng hấp trong chén nhỏ, phủ tôm chấy, hành phi. Một trong những món bánh nổi tiếng nhất của xứ Huế.</p>
            </div>
          </div>
          <div class="dish-card">
            <div class="dish-image">
              <img src="${pageContext.request.contextPath}/assets/images/quangba/banhnam.jpg" alt="Bánh Nậm">
            </div>
            <div class="dish-content">
              <div class="dish-header">
                <h3>Bánh Nậm</h3>
                <span class="origin-badge">Truyền thống lâu đời</span>
              </div>
              <p>Bánh bột gạo mềm mịn gói trong lá chuối, nhân tôm thịt. Hương thơm của lá chuối hòa quyện cùng vị béo ngậy.</p>
            </div>
          </div>
          <div class="dish-card">
            <div class="dish-image">
              <img src="${pageContext.request.contextPath}/assets/images/quangba/banhlochue.jpg" alt="Bánh Lọc">
            </div>
            <div class="dish-content">
              <div class="dish-header">
                <h3>Bánh Lọc</h3>
                <span class="origin-badge">Nghệ thuật ẩm thực</span>
              </div>
              <p>Bánh bột lọc trong suốt như pha lê, nhân tôm thịt dai ngon. Thể hiện sự tinh tế trong nghệ thuật ẩm thực Huế.</p>
            </div>
          </div>
          <div class="dish-card">
            <div class="dish-image">
              <img src="${pageContext.request.contextPath}/assets/images/quangba/nemlui.png" alt="Nem Lụi">
            </div>
            <div class="dish-content">
              <div class="dish-header">
                <h3>Nem Lụi</h3>
                <span class="origin-badge">Món nướng đặc sắc</span>
              </div>
              <p>Thịt heo băm nhuyễn quấn quanh que tre nướng than hồng, cuốn bánh tráng với rau sống và nước lèo đậm đà.</p>
            </div>
          </div>
        </div>
      </div>
    </section>

    <section class="characteristics">
      <div class="container">
        <div class="section-header">
          <span class="badge badge-primary">Đặc Trưng</span>
          <h2>Nét Riêng Ẩm Thực Huế</h2>
          <p>Điều gì khiến ẩm thực Huế trở nên độc đáo và khác biệt so với các vùng miền khác?</p>
        </div>
        <div class="char-grid">
          <div class="char-card">
            <div class="char-icon red">
              <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M8.5 14.5A2.5 2.5 0 0 0 11 12c0-1.38-.5-2-1-3-1.072-2.143-.224-4.054 2-6 .5 2.5 2 4.9 4 6.5 2 1.6 3 3.5 3 5.5a7 7 0 1 1-14 0c0-1.153.433-2.294 1-3a2.5 2.5 0 0 0 2.5 2.5z"/></svg>
            </div>
            <h3>Vị Cay Đặc Trưng</h3>
            <p>Ớt tươi và ớt bột tạo nên hương vị cay nồng không lẫn vào đâu được</p>
          </div>
          <div class="char-card">
            <div class="char-icon amber">
              <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M11.562 3.266a.5.5 0 0 1 .876 0L15.39 8.87a1 1 0 0 0 1.516.294L21.183 5.5a.5.5 0 0 1 .798.519l-2.834 10.246a1 1 0 0 1-.956.734H5.81a1 1 0 0 1-.957-.734L2.02 6.02a.5.5 0 0 1 .798-.519l4.276 3.664a1 1 0 0 0 1.516-.294z"/><path d="M5 21h14"/></svg>
            </div>
            <h3>Cung Đình Tinh Tế</h3>
            <p>Kế thừa nghệ thuật ẩm thực hoàng gia triều Nguyễn qua hàng trăm năm</p>
          </div>
          <div class="char-card">
            <div class="char-icon green">
              <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M11 20A7 7 0 0 1 9.8 6.1C15.5 5 17 4.48 19 2c1 2 2 4.18 2 8 0 5.5-4.78 10-10 10Z"/><path d="M2 21c0-3 1.85-5.36 5.08-6C9.5 14.52 12 13 13 12"/></svg>
            </div>
            <h3>Rau Sống Phong Phú</h3>
            <p>Mâm rau sống đa dạng với hàng chục loại rau thơm đặc trưng xứ Huế</p>
          </div>
          <div class="char-card">
            <div class="char-icon purple">
              <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
            </div>
            <h3>Trình Bày Nghệ Thuật</h3>
            <p>Mỗi món ăn là một tác phẩm với màu sắc hài hòa và bố cục cân đối</p>
          </div>
        </div>
      </div>
    </section>

    <section class="quote-section">
      <div class="container">
        <div class="quote-mark">"</div>
        <blockquote>
          Ăn cơm Huế không chỉ để no bụng, mà còn để thưởng thức cái đẹp, cái tinh tế của một nền văn hóa ẩm thực đã được gìn giữ qua bao đời.
        </blockquote>
        <p class="quote-author">— Tri thức dân gian xứ Huế</p>
      </div>
    </section>
  </main>

  <jsp:include page="../layouts/Footer.jsp" />
</body>
</html>