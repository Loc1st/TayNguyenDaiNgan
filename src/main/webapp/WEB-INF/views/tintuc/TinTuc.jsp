<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %> <!-- Bật tính năng dịch mã EL -->
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!-- Nhúng Header -->
<jsp:include page="../layouts/Header.jsp" />

<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Tin Tức - Hương Vị Huế</title>
  <!-- Link CSS đã cập nhật đường dẫn tuyệt đối -->
  <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/tintuc.css">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600;700&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
</head>
<body>
  <main>
    <!-- Hero Section -->
    <section class="hero">
      <div class="hero-overlay"></div>
      <div class="hero-content">
        <span class="badge badge-secondary">Cập nhật mới nhất</span>
        <h1>Tin Tức <span class="text-gold">Ẩm Thực</span></h1>
        <p>Khám phá những câu chuyện thú vị, bí quyết nấu ăn và xu hướng ẩm thực mới nhất từ xứ Huế - nơi tinh hoa văn hóa ẩm thực cung đình hội tụ.</p>
      </div>
    </section>

    <!-- Categories Section -->
    <section class="categories">
      <div class="container">
        <div class="categories-list">
          <a href="#" class="category-tag active">Tất cả</a>
          <a href="#" class="category-tag">Công thức</a>
          <a href="#" class="category-tag">Văn hóa ẩm thực</a>
          <a href="#" class="category-tag">Sự kiện</a>
          <a href="#" class="category-tag">Mẹo nấu ăn</a>
          <a href="#" class="category-tag">Review</a>
        </div>
      </div>
    </section>

    <!-- Featured News Section -->
    <section class="featured-news">
      <div class="container">
        <div class="section-header">
          <span class="badge badge-primary">Nổi Bật</span>
          <h2>Tin Tức Mới Nhất</h2>
          <p>Những bài viết được quan tâm nhất về ẩm thực cố đô Huế</p>
        </div>
        <div class="featured-grid">
          <!-- Featured Main -->
          <article class="news-card featured-main">
            <div class="news-image">
              <img src="${pageContext.request.contextPath}/assets/images/baiviet/amthuccungdinh.jpg?height=500&width=800" alt="Lễ hội ẩm thực cung đình">
              <span class="news-badge">Sự kiện</span>
            </div>
            <div class="news-content">
              <div class="news-meta">
                <span class="news-date">
                  <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect width="18" height="18" x="3" y="4" rx="2" ry="2"/><line x1="16" x2="16" y1="2" y2="6"/><line x1="8" x2="8" y1="2" y2="6"/><line x1="3" x2="21" y1="10" y2="10"/></svg>
                  15 Tháng 12, 2024
                </span>
                <span class="news-category">Sự kiện</span>
              </div>
              <h3>Festival Ẩm Thực Huế 2024: Hành Trình Khám Phá Di Sản Cung Đình</h3>
              <p>Festival Ẩm Thực Huế 2024 quy tụ hơn 50 nghệ nhân ẩm thực hàng đầu, mang đến trải nghiệm độc đáo về ẩm thực cung đình và dân gian xứ Huế. Sự kiện kéo dài 5 ngày với nhiều hoạt động hấp dẫn...</p>
              <a href="#" class="read-more">
                Đọc tiếp
                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M5 12h14"/><path d="m12 5 7 7-7 7"/></svg>
              </a>
            </div>
          </article>

          <!-- Featured Side -->
          <div class="featured-side">
            <article class="news-card horizontal">
              <div class="news-image">
                <img src="${pageContext.request.contextPath}/assets/images/baiviet/naubunbo.jpg?height=200&width=300" alt="Bí quyết nấu bún bò">
              </div>
              <div class="news-content">
                <div class="news-meta">
                  <span class="news-date">12 Tháng 12, 2024</span>
                </div>
                <h4>Bí Quyết Nấu Bún Bò Huế Chuẩn Vị Từ Nghệ Nhân</h4>
                <a href="#" class="read-more">Đọc tiếp</a>
              </div>
            </article>
            <article class="news-card horizontal">
              <div class="news-image">
                <img src="${pageContext.request.contextPath}/assets/images/baiviet/touramthuc.jpg?height=200&width=300" alt="Tour ẩm thực đường phố">
              </div>
              <div class="news-content">
                <div class="news-meta">
                  <span class="news-date">10 Tháng 12, 2024</span>
                </div>
                <h4>Top 10 Quán Ăn Đường Phố Huế Không Thể Bỏ Lỡ</h4>
                <a href="#" class="read-more">Đọc tiếp</a>
              </div>
            </article>
            <article class="news-card horizontal">
              <div class="news-image">
                <img src="${pageContext.request.contextPath}/assets/images/baiviet/rauthom.jpg?height=200&width=300" alt="Rau thơm Huế">
              </div>
              <div class="news-content">
                <div class="news-meta">
                  <span class="news-date">08 Tháng 12, 2024</span>
                </div>
                <h4>Khám Phá Thế Giới Rau Thơm Độc Đáo Của Xứ Huế</h4>
                <a href="#" class="read-more">Đọc tiếp</a>
              </div>
            </article>
          </div>
        </div>
      </div>
    </section>

    <!-- All News Section -->
    <section class="all-news">
      <div class="container">
        <div class="section-header">
          <span class="badge badge-secondary">Khám Phá</span>
          <h2>Tất Cả Bài Viết</h2>
          <p>Đọc thêm những câu chuyện về ẩm thực và văn hóa xứ Huế</p>
        </div>
        <div class="news-grid">
          <!-- News Item 1 -->
          <article class="news-card">
            <div class="news-image">
              <img src="${pageContext.request.contextPath}/assets/images/baiviet/banhbeohue.jpg?height=300&width=400" alt="Bánh bèo Huế">
              <span class="news-badge">Công thức</span>
            </div>
            <div class="news-content">
              <div class="news-meta">
                <span class="news-date">
                  <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect width="18" height="18" x="3" y="4" rx="2" ry="2"/><line x1="16" x2="16" y1="2" y2="6"/><line x1="8" x2="8" y1="2" y2="6"/><line x1="3" x2="21" y1="10" y2="10"/></svg>
                  05 Tháng 12, 2024
                </span>
              </div>
              <h3>Cách Làm Bánh Bèo Huế Thơm Ngon Đúng Điệu</h3>
              <p>Hướng dẫn chi tiết cách làm bánh bèo Huế với bột mềm mịn, nhân tôm chấy thơm phức và nước mắm đậm đà...</p>
              <a href="#" class="read-more">
                Đọc tiếp
                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M5 12h14"/><path d="m12 5 7 7-7 7"/></svg>
              </a>
            </div>
          </article>

          <!-- News Item 2 -->
          <article class="news-card">
            <div class="news-image">
              <img src="${pageContext.request.contextPath}/assets/images/baiviet/vanhoabephue.jpg?height=300&width=400" alt="Bếp Huế xưa">
              <span class="news-badge">Văn hóa</span>
            </div>
            <div class="news-content">
              <div class="news-meta">
                <span class="news-date">
                  <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect width="18" height="18" x="3" y="4" rx="2" ry="2"/><line x1="16" x2="16" y1="2" y2="6"/><line x1="8" x2="8" y1="2" y2="6"/><line x1="3" x2="21" y1="10" y2="10"/></svg>
                  03 Tháng 12, 2024
                </span>
              </div>
              <h3>Văn Hóa Bếp Huế: Nơi Lưu Giữ Hồn Cố Đô</h3>
              <p>Khám phá không gian bếp truyền thống của người Huế - nơi mỗi góc bếp đều chứa đựng câu chuyện văn hóa...</p>
              <a href="#" class="read-more">
                Đọc tiếp
                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M5 12h14"/><path d="m12 5 7 7-7 7"/></svg>
              </a>
            </div>
          </article>

          <!-- News Item 3 -->
          <article class="news-card">
            <div class="news-image">
              <img src="${pageContext.request.contextPath}/assets/images/baiviet/comhenhue.jpg?height=300&width=400" alt="Cơm hến Huế">
              <span class="news-badge">Công thức</span>
            </div>
            <div class="news-content">
              <div class="news-meta">
                <span class="news-date">
                  <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect width="18" height="18" x="3" y="4" rx="2" ry="2"/><line x1="16" x2="16" y1="2" y2="6"/><line x1="8" x2="8" y1="2" y2="6"/><line x1="3" x2="21" y1="10" y2="10"/></svg>
                  01 Tháng 12, 2024
                </span>
              </div>
              <h3>Cơm Hến - Món Ăn Bình Dị Mang Hồn Sông Hương</h3>
              <p>Câu chuyện về món cơm hến - từ những buổi sáng sớm bên bờ sông Hương đến bàn ăn của người Huế...</p>
              <a href="#" class="read-more">
                Đọc tiếp
                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M5 12h14"/><path d="m12 5 7 7-7 7"/></svg>
              </a>
            </div>
          </article>

          <!-- News Item 4 -->
          <article class="news-card">
            <div class="news-image">
              <img src="${pageContext.request.contextPath}/assets/images/baiviet/meonauan.jpg?height=300&width=400" alt="Mẹo nấu ăn Huế">
              <span class="news-badge">Mẹo hay</span>
            </div>
            <div class="news-content">
              <div class="news-meta">
                <span class="news-date">
                  <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect width="18" height="18" x="3" y="4" rx="2" ry="2"/><line x1="16" x2="16" y1="2" y2="6"/><line x1="8" x2="8" y1="2" y2="6"/><line x1="3" x2="21" y1="10" y2="10"/></svg>
                  28 Tháng 11, 2024
                </span>
              </div>
              <h3>7 Mẹo Nấu Ăn Của Người Huế Bạn Nên Biết</h3>
              <p>Những bí quyết nhỏ nhưng tạo nên sự khác biệt lớn trong ẩm thực Huế mà các bà nội trợ truyền nhau...</p>
              <a href="#" class="read-more">
                Đọc tiếp
                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M5 12h14"/><path d="m12 5 7 7-7 7"/></svg>
              </a>
            </div>
          </article>

          <!-- News Item 5 -->
          <article class="news-card">
            <div class="news-image">
              <img src="${pageContext.request.contextPath}/assets/images/baiviet/chayhue.jpg?height=300&width=400" alt="Ẩm thực chay Huế">
              <span class="news-badge">Văn hóa</span>
            </div>
            <div class="news-content">
              <div class="news-meta">
                <span class="news-date">
                  <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect width="18" height="18" x="3" y="4" rx="2" ry="2"/><line x1="16" x2="16" y1="2" y2="6"/><line x1="8" x2="8" y1="2" y2="6"/><line x1="3" x2="21" y1="10" y2="10"/></svg>
                  25 Tháng 11, 2024
                </span>
              </div>
              <h3>Ẩm Thực Chay Huế: Thanh Tịnh Từ Cửa Thiền</h3>
              <p>Huế - vùng đất của chùa chiền cũng là nơi phát triển nền ẩm thực chay tinh tế bậc nhất Việt Nam...</p>
              <a href="#" class="read-more">
                Đọc tiếp
                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M5 12h14"/><path d="m12 5 7 7-7 7"/></svg>
              </a>
            </div>
          </article>

          <!-- News Item 6 -->
          <article class="news-card">
            <div class="news-image">
              <img src="${pageContext.request.contextPath}/assets/images/baiviet/chodongba.jpg?height=300&width=400" alt="Chợ Huế">
              <span class="news-badge">Review</span>
            </div>
            <div class="news-content">
              <div class="news-meta">
                <span class="news-date">
                  <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect width="18" height="18" x="3" y="4" rx="2" ry="2"/><line x1="16" x2="16" y1="2" y2="6"/><line x1="8" x2="8" y1="2" y2="6"/><line x1="3" x2="21" y1="10" y2="10"/></svg>
                  22 Tháng 11, 2024
                </span>
              </div>
              <h3>Khám Phá Chợ Đông Ba - Thiên Đường Ẩm Thực</h3>
              <p>Dạo quanh chợ Đông Ba để tìm hiểu những nguyên liệu tươi ngon và món ăn đường phố hấp dẫn...</p>
              <a href="#" class="read-more">
                Đọc tiếp
                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M5 12h14"/><path d="m12 5 7 7-7 7"/></svg>
              </a>
            </div>
          </article>
        </div>

        <!-- Pagination -->
        <div class="pagination">
          <a href="#" class="page-btn active">1</a>
          <a href="#" class="page-btn">2</a>
          <a href="#" class="page-btn">3</a>
          <span class="page-dots">...</span>
          <a href="#" class="page-btn">10</a>
          <a href="#" class="page-btn next">
            Tiếp
            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="m9 18 6-6-6-6"/></svg>
          </a>
        </div>
      </div>
    </section>

    <!-- Newsletter Section -->
    <section class="newsletter">
      <div class="container">
        <div class="newsletter-content">
          <div class="newsletter-icon">
            <svg xmlns="http://www.w3.org/2000/svg" width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect width="20" height="16" x="2" y="4" rx="2"/><path d="m22 7-8.97 5.7a1.94 1.94 0 0 1-2.06 0L2 7"/></svg>
          </div>
          <h2>Đăng Ký Nhận Tin</h2>
          <p>Nhận những bài viết mới nhất về ẩm thực Huế và công thức nấu ăn độc quyền qua email</p>
          <form class="newsletter-form">
            <input type="email" placeholder="Nhập email của bạn" required>
            <button type="submit">Đăng ký</button>
          </form>
        </div>
      </div>
    </section>
  </main>

  <!-- Nhúng Footer -->
  <jsp:include page="../layoutsFooter.jsp" />
</body>
</html>