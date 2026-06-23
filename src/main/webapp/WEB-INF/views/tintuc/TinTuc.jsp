<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="../layouts/Header.jsp"/>
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/assets/css/tintuc.css">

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

  <section class="featured-news">
    <div class="container">

      <div class="news-grid">

        <c:forEach var="bv" items="${danhsach}">

          <article class="news-card">

            <div class="news-image">

              <c:if test="${not empty bv.anhBaiViet}">

                <img src="${pageContext.request.contextPath}/assets/images/baiviet/${bv.anhBaiViet}"
                     alt="${bv.anhBaiViet}">

              </c:if>

            </div>

            <div class="news-content">

              <h3>${bv.tieuDe}</h3>

              <p>${bv.tomTat}</p>

              <a class="read-more"
                 href="${pageContext.request.contextPath}/news?action=detail&id=${bv.maBaiViet}">
                Đọc tiếp
              </a>

            </div>

          </article>

        </c:forEach>

      </div>

    </div>
  </section>

</main>

<jsp:include page="../layouts/Footer.jsp"/>