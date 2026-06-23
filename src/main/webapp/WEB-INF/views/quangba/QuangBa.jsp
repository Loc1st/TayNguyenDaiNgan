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
        <span class="badge badge-secondary">Tinh Hoa Đại Ngàn</span>
        <h1>Hương Vị <span class="text-gold">Tây Nguyên</span></h1>
        <p>Khám phá những sản vật nổi tiếng của vùng đất đại ngàn, nơi hội tụ văn hóa bản địa đặc sắc, thiên nhiên hùng vĩ và những hương vị độc đáo của núi rừng Tây <Nguyên class=""></Nguyên></p>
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
            <h3>Cà Phê Thượng Hạng</h3>
            <p>Tuyển chọn từ những vùng cà phê nổi tiếng nhất Tây Nguyên</p>
          </div>
          <div class="feature-card">
            <div class="feature-icon">
              <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 2v7c0 1.1.9 2 2 2h4a2 2 0 0 0 2-2V2"/><path d="M7 2v20"/><path d="M21 15V2a5 5 0 0 0-5 5v6c0 1.1.9 2 2 2h3Zm0 0v7"/></svg>
            </div>
            <h3>Đặc Sản Chính Gốc</h3>
            <p>Thu mua trực tiếp từ các hộ sản xuất địa phương uy tín</p>
          </div>
          <div class="feature-card">
            <div class="feature-icon">
              <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M19 14c1.49-1.46 3-3.21 3-5.5A5.5 5.5 0 0 0 16.5 3c-1.76 0-3 .5-4.5 2-1.5-1.5-2.74-2-4.5-2A5.5 5.5 0 0 0 2 8.5c0 2.3 1.5 4.05 3 5.5l7 7Z"/></svg>
            </div>
            <h3>Tinh Hoa Đại Ngàn</h3>
            <p>Mang giá trị văn hóa và hương vị núi rừng đến mọi gia đình</p>
          </div>
        </div>
      </div>
    </section>

    <section class="introduction">
      <div class="container">F
        <div class="intro-grid">
          <div class="intro-images">
            <div class="intro-main-image">
              <img src="${pageContext.request.contextPath}/assets/images/quangba/taynguyen3.jpg" alt="Ẩm thực cung đình Huế">
            </div>
            <div class="intro-small-image">
              <img src="${pageContext.request.contextPath}/assets/images/quangba/taynguyen2.jpg" alt="Đầu bếp Huế">
            </div>
          </div>
          <div class="intro-content">
            <span class="badge badge-primary">Về Tây Nguyên</span>
            <h2>Tinh Hoa Đặc Sản Tây Nguyên</h2>
            <p>
              Tây Nguyên là vùng đất nổi tiếng với những cao nguyên rộng lớn, những đồi cà phê bạt ngàn và nền văn hóa đặc sắc của các dân tộc bản địa. Đây là nơi sản sinh ra nhiều đặc sản nổi tiếng được yêu thích trên khắp cả nước.
            </p>
            <p>
              Từ cà phê Buôn Ma Thuột, mật ong rừng, hạt mắc ca đến bò một nắng và muối kiến vàng, mỗi sản phẩm đều mang trong mình hương vị đặc trưng của đất đỏ bazan và khí hậu cao nguyên.
            </p>
            <div class="stats">
              <div class="stat">
                <span class="stat-number">200+</span>
                <span class="stat-label">Đặc sản nổi tiếng</span>
              </div>
              <div class="stat">
                <span class="stat-number">5</span>
                <span class="stat-label">Tỉnh thành</span>
              </div>
              <div class="stat">
                <span class="stat-number">2005</span>
                <span class="stat-label">Di sản Cồng Chiêng</span>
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
          <h2>Đặc Sản Tây Nguyên</h2>
          <p>Những sản vật nổi tiếng nhất của vùng đất đại ngàn, mang đậm dấu ấn thiên nhiên và văn hóa Tây Nguyên.</p>
        </div>
        <div class="dishes-grid">
          <div class="dish-card highlight">
            <div class="dish-image">
              <img src="${pageContext.request.contextPath}/assets/images/quangba/Bò Một Nắng.jpg" alt="Bún Bò Huế">
              <span class="dish-badge">Nổi tiếng nhất</span>
            </div>
            <div class="dish-content">
              <div class="dish-header">
                <h3>Cà Phê Buôn Ma Thuột</h3>
                <span class="origin-badge">Đặc sản nổi tiếng nhất</span>
              </div>
              <p>Hương vị đậm đà, thơm nồng đặc trưng được tạo nên từ vùng đất bazan màu mỡ của Tây Nguyên.</p>
            </div>
          </div>
          <div class="dish-card">
            <div class="dish-image">
              <img src="${pageContext.request.contextPath}/assets/images/quangba/Mật Ong Rừng.jpg" alt="Cơm Hến">
            </div>
            <div class="dish-content">
              <div class="dish-header">
                <h3>Mật Ong Rừng</h3>
                <span class="origin-badge">Tinh túy thiên nhiên</span>
              </div>
              <p>Sản phẩm tự nhiên được khai thác từ những cánh rừng nguyên sinh của đại ngàn.</p>
            </div>
          </div>
          <div class="dish-card">
            <div class="dish-image">
              <img src="${pageContext.request.contextPath}/assets/images/quangba/Hạt Mắc Ca.jpg" alt="Bánh Bèo">
            </div>
            <div class="dish-content">
              <div class="dish-header">
                <h3>Hạt Mắc Ca</h3>
                <span class="origin-badge">Giàu dinh dưỡng</span>
              </div>
              <p>Loại hạt cao cấp với vị béo bùi tự nhiên, được trồng tại các cao nguyên mát mẻ.</p>
            </div>
          </div>
          <div class="dish-card">
            <div class="dish-image">
              <img src="${pageContext.request.contextPath}/assets/images/quangba/Tiêu Đen Gia Lai.jpg" alt="Bánh Nậm">
            </div>
            <div class="dish-content">
              <div class="dish-header">
                <h3>Tiêu Đen Gia Lai</h3>
                <span class="origin-badge">Đặc sản cao nguyên</span>
              </div>
              <p>Hạt tiêu thơm cay tự nhiên được canh tác trên vùng đất đỏ bazan giàu dinh dưỡng.</p>
            </div>
          </div>
          <div class="dish-card">
            <div class="dish-image">
              <img src="${pageContext.request.contextPath}/assets/images/quangba/Muối Kiến Vàng.jpg" alt="Bánh Lọc">
            </div>
            <div class="dish-content">
              <div class="dish-header">
                <h3>Bò Một Nắng</h3>
                <span class="origin-badge">Đặc sản trứ danh</span>
              </div>
              <p>Thịt bò được tẩm ướp gia vị truyền thống rồi phơi nắng tạo nên hương vị đặc biệt.</p>
            </div>
          </div>
          <div class="dish-card">
            <div class="dish-image">
              <img src="${pageContext.request.contextPath}/assets/images/quangba/Cà Phê Buôn Ma Thuột.jpg" alt="Nem Lụi">
            </div>
            <div class="dish-content">
              <div class="dish-header">
                <h3>Muối Kiến Vàng</h3>
                <span class="origin-badge">Hương vị độc đáo</span>
              </div>
              <p>Món gia vị nổi tiếng của người dân Tây Nguyên với vị chua, cay và thơm đặc trưng.</p>
            </div>
          </div>
        </div>
      </div>
    </section>

    <section class="characteristics">
      <div class="container">
        <div class="section-header">
          <span class="badge badge-primary">Đặc Trưng</span>
          <h2>Nét Riêng Đặc Sản Tây Nguyên</h2>

          <p>
            Điều gì khiến đặc sản Tây Nguyên trở nên độc đáo và được yêu thích trên khắp Việt Nam?
          </p>
        </div>
        <div class="char-grid">
          <div class="char-card">
            <div class="char-icon red">
              <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M8.5 14.5A2.5 2.5 0 0 0 11 12c0-1.38-.5-2-1-3-1.072-2.143-.224-4.054 2-6 .5 2.5 2 4.9 4 6.5 2 1.6 3 3.5 3 5.5a7 7 0 1 1-14 0c0-1.153.433-2.294 1-3a2.5 2.5 0 0 0 2.5 2.5z"/></svg>
            </div>
            <h3>Khí Hậu Cao Nguyên</h3>
            <p>Điều kiện tự nhiên lý tưởng tạo nên chất lượng đặc biệt cho nông sản Tây Nguyên</p>
          </div>
          <div class="char-card">
            <div class="char-icon amber">
              <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M11.562 3.266a.5.5 0 0 1 .876 0L15.39 8.87a1 1 0 0 0 1.516.294L21.183 5.5a.5.5 0 0 1 .798.519l-2.834 10.246a1 1 0 0 1-.956.734H5.81a1 1 0 0 1-.957-.734L2.02 6.02a.5.5 0 0 1 .798-.519l4.276 3.664a1 1 0 0 0 1.516-.294z"/><path d="M5 21h14"/></svg>
            </div>
            <h3>Đất Đỏ Bazan</h3>
            <p>Loại đất màu mỡ nổi tiếng giúp cây trồng phát triển với chất lượng vượt trội</p>
          </div>
          <div class="char-card">
            <div class="char-icon green">
              <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M11 20A7 7 0 0 1 9.8 6.1C15.5 5 17 4.48 19 2c1 2 2 4.18 2 8 0 5.5-4.78 10-10 10Z"/><path d="M2 21c0-3 1.85-5.36 5.08-6C9.5 14.52 12 13 13 12"/></svg>
            </div>
            <h3>Nguồn Gốc Tự Nhiên</h3>
            <p>Nhiều sản phẩm được khai thác và sản xuất theo phương thức truyền thống</p>
          </div>
          <div class="char-card">
            <div class="char-icon purple">
              <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
            </div>
            <h3>Bản Sắc Văn Hóa</h3>
            <p>Mỗi sản vật đều gắn liền với đời sống và văn hóa của các dân tộc Tây Nguyên</p>
          </div>
        </div>
      </div>
    </section>

    <section class="quote-section">
      <div class="container">
        <div class="quote-mark">"</div>
        <blockquote>
          Những đặc sản Tây Nguyên không chỉ là món quà của thiên nhiên, mà còn là kết tinh của đất đỏ bazan, khí hậu cao nguyên và bản sắc văn hóa đại ngàn.
        </blockquote>

        <p class="quote-author">
          — Tinh Hoa Tây Nguyên
        </p>
      </div>
    </section>
  </main>

  <jsp:include page="../layouts/Footer.jsp" />
</body>
</html>