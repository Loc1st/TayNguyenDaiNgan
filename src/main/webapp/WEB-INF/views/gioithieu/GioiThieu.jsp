<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="../layouts/Header.jsp" />

<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Giới Thiệu - Hương Vị Huế</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/gioithieu.css">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600;700&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
</head>
<body>
  <main>
    <section class="hero">
      <div class="hero-overlay"></div>
      <div class="hero-content">
        <span class="badge badge-dark">Về chúng tôi</span>
        <h1>Khám Phá <span class="text-accent">Xứ Huế</span></h1>
        <p>Vùng đất cố đô với bề dày lịch sử ngàn năm, nơi hội tụ tinh hoa ẩm thực và văn hóa Việt Nam</p>
      </div>
    </section>

    <section class="intro-section">
      <div class="container">
        <div class="intro-grid">
          <div class="intro-content">
            <span class="section-label">Giới thiệu</span>
            <h2>Huế - Vùng Đất Di Sản</h2>
            <p>Huế, thành phố nằm bên dòng sông Hương thơ mộng, từng là kinh đô của Việt Nam dưới triều Nguyễn (1802-1945). Với hơn 140 năm là trung tâm chính trị, văn hóa của cả nước, Huế đã tích lũy một kho tàng di sản văn hóa vô giá.</p>
            <p>Quần thể di tích Cố đô Huế được UNESCO công nhận là Di sản Văn hóa Thế giới năm 1993, bao gồm Hoàng thành, các lăng tẩm vua Nguyễn, và nhiều công trình kiến trúc độc đáo khác.</p>
            <div class="intro-stats">
              <div class="stat-item">
                <span class="stat-number">1802</span>
                <span class="stat-label">Năm thành lập kinh đô</span>
              </div>
              <div class="stat-item">
                <span class="stat-number">1993</span>
                <span class="stat-label">Di sản UNESCO</span>
              </div>
              <div class="stat-item">
                <span class="stat-number">100+</span>
                <span class="stat-label">Món ăn đặc sản</span>
              </div>
            </div>
          </div>
          <div class="intro-image">
            <img src="${pageContext.request.contextPath}/assets/images/gioithieu/codohue.jpg" alt="Cố đô Huế">
            <div class="image-accent"></div>
          </div>
        </div>
      </div>
    </section>

    <section class="story-section">
      <div class="container">
        <div class="story-header">
          <span class="section-label">Câu chuyện của chúng tôi</span>
          <h2>Hương Vị Huế - Nơi Gìn Giữ Tinh Hoa Ẩm Thực</h2>
          <p>Chúng tôi tự hào là đơn vị tiên phong trong việc bảo tồn và phát triển ẩm thực truyền thống xứ Huế</p>
        </div>
        <div class="story-timeline">
          <div class="timeline-item">
            <div class="timeline-dot"></div>
            <div class="timeline-content">
              <span class="timeline-year">2010</span>
              <h3>Khởi đầu</h3>
              <p>Hương Vị Huế được thành lập bởi những người con xứ Huế với tình yêu ẩm thực quê hương và mong muốn lan tỏa văn hóa ẩm thực Huế đến mọi miền đất nước.</p>
            </div>
          </div>
          <div class="timeline-item">
            <div class="timeline-dot"></div>
            <div class="timeline-content">
              <span class="timeline-year">2015</span>
              <h3>Phát triển</h3>
              <p>Mở rộng hệ thống với 5 chi nhánh tại các thành phố lớn, đồng thời xây dựng mạng lưới đầu bếp và nghệ nhân ẩm thực Huế chính gốc.</p>
            </div>
          </div>
          <div class="timeline-item">
            <div class="timeline-dot"></div>
            <div class="timeline-content">
              <span class="timeline-year">2020</span>
              <h3>Chuyển đổi số</h3>
              <p>Ra mắt nền tảng đặt hàng trực tuyến, mang ẩm thực Huế đến gần hơn với khách hàng trên toàn quốc thông qua dịch vụ giao hàng tận nơi.</p>
            </div>
          </div>
          <div class="timeline-item">
            <div class="timeline-dot"></div>
            <div class="timeline-content">
              <span class="timeline-year">2024</span>
              <h3>Hiện tại</h3>
              <p>Phục vụ hơn 100,000 khách hàng mỗi năm, với hơn 100 món ăn đặc sản và đội ngũ 50+ đầu bếp chuyên nghiệp.</p>
            </div>
          </div>
        </div>
      </div>
    </section>

    <section class="cuisine-section">
      <div class="container">
        <div class="cuisine-header">
          <span class="section-label">Ẩm thực Huế</span>
          <h2>Tinh Hoa Ẩm Thực Cung Đình & Dân Gian</h2>
          <p>Ẩm thực Huế nổi tiếng với sự tinh tế, cầu kỳ trong cách chế biến và trình bày, mang đậm dấu ấn hoàng gia</p>
        </div>
        <div class="cuisine-grid">
          <div class="cuisine-card cuisine-card-large">
            <div class="cuisine-image">
              <img src="${pageContext.request.contextPath}/assets/images/gioithieu/bunbohue.jpg" alt="Bún bò Huế">
              <div class="cuisine-overlay">
                <span class="cuisine-badge">Đặc sản</span>
              </div>
            </div>
            <div class="cuisine-content">
              <h3>Bún Bò Huế</h3>
              <p>Bún bò Huế - biểu tượng ẩm thực của xứ Huế với nước dùng đậm đà từ xương bò hầm cùng sả, mắm ruốc. Điểm nhấn là những lát thịt bò bắp, chả cua, giò heo và rau sống tươi ngon.</p>
              <div class="cuisine-meta">
                <span class="meta-item">
                  <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/></svg>
                  30 phút
                </span>
                <span class="meta-item">
                  <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M19 14c1.49-1.46 3-3.21 3-5.5A5.5 5.5 0 0 0 16.5 3c-1.76 0-3 .5-4.5 2-1.5-1.5-2.74-2-4.5-2A5.5 5.5 0 0 0 2 8.5c0 2.3 1.5 4.05 3 5.5l7 7Z"/></svg>
                  Yêu thích nhất
                </span>
              </div>
            </div>
          </div>

          <div class="cuisine-card">
            <div class="cuisine-image">
              <img src="${pageContext.request.contextPath}/assets/images/gioithieu/banhbeohue.jpg" alt="Bánh bèo">
            </div>
            <div class="cuisine-content">
              <h3>Bánh Bèo</h3>
              <p>Bánh bèo chén nhỏ xinh với lớp tôm chấy vàng ươm, mỡ hành thơm béo, ăn kèm nước mắm chua ngọt.</p>
            </div>
          </div>

          <div class="cuisine-card">
            <div class="cuisine-image">
              <img src="${pageContext.request.contextPath}/assets/images/gioithieu/banhlochue.jpg" alt="Bánh lọc">
            </div>
            <div class="cuisine-content">
              <h3>Bánh Lọc</h3>
              <p>Vỏ bánh trong vắt làm từ bột năng, nhân tôm thịt đậm đà, gói trong lá chuối xanh thơm.</p>
            </div>
          </div>

          <div class="cuisine-card">
            <div class="cuisine-image">
              <img src="${pageContext.request.contextPath}/assets/images/gioithieu/comhenhue.jpg" alt="Cơm hến">
            </div>
            <div class="cuisine-content">
              <h3>Cơm Hến</h3>
              <p>Cơm nguội trộn hến xào, rau sống, đậu phộng rang, ruốc - món ăn bình dân đậm chất Huế.</p>
            </div>
          </div>

          <div class="cuisine-card">
            <div class="cuisine-image">
              <img src="${pageContext.request.contextPath}/assets/images/gioithieu/banhnamhue.jpg" alt="Bánh nậm">
            </div>
            <div class="cuisine-content">
              <h3>Bánh Nậm</h3>
              <p>Bánh bột gạo mềm mịn, nhân tôm chấy thơm ngon, gói lá chuối hấp dẫn.</p>
            </div>
          </div>

          <div class="cuisine-card">
            <div class="cuisine-image">
              <img src="${pageContext.request.contextPath}/assets/images/gioithieu/chehue.jpg" alt="Chè Huế">
            </div>
            <div class="cuisine-content">
              <h3>Chè Huế</h3>
              <p>Chè Huế nổi tiếng với hơn 30 loại, từ chè bột lọc, chè hạt sen đến chè đậu ngự.</p>
            </div>
          </div>
        </div>
      </div>
    </section>

    <section class="values-section">
      <div class="container">
        <div class="values-header">
          <span class="section-label">Giá trị cốt lõi</span>
          <h2>Cam Kết Của Chúng Tôi</h2>
        </div>
        <div class="values-grid">
          <div class="value-card">
            <div class="value-icon">
              <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10"/><path d="m9 12 2 2 4-4"/></svg>
            </div>
            <h3>Chất Lượng Hàng Đầu</h3>
            <p>Nguyên liệu tươi ngon, được tuyển chọn kỹ lưỡng từ các vùng nguyên liệu uy tín tại Huế và miền Trung.</p>
          </div>
          <div class="value-card">
            <div class="value-icon">
              <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M6 13.87A4 4 0 0 1 7.41 6a5.11 5.11 0 0 1 1.05-1.54 5 5 0 0 1 7.08 0A5.11 5.11 0 0 1 16.59 6 4 4 0 0 1 18 13.87V21H6Z"/><line x1="6" x2="18" y1="17" y2="17"/></svg>
            </div>
            <h3>Công Thức Truyền Thống</h3>
            <p>Gìn giữ và phát huy công thức nấu ăn truyền thống được truyền lại qua nhiều thế hệ đầu bếp Huế.</p>
          </div>
          <div class="value-card">
            <div class="value-icon">
              <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M19 14c1.49-1.46 3-3.21 3-5.5A5.5 5.5 0 0 0 16.5 3c-1.76 0-3 .5-4.5 2-1.5-1.5-2.74-2-4.5-2A5.5