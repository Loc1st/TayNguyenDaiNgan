<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="../layouts/Header.jsp"/>
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/assets/css/tintuc_chitiet.css">

<main>

  <section class="hero">

    <div class="hero-overlay"></div>

    <div class="hero-content">

            <span class="badge badge-secondary">

              ${baiviet.nguoiDang}

            </span>

      <h1>

        ${baiviet.tieuDe}

      </h1>

      <p>

        ${baiviet.ngayDang}

      </p>

    </div>

  </section>

  <section class="news-detail">

    <div class="container">

      <c:if test="${not empty baiviet.anhBaiViet}">

        <div class="news-detail-image">

          <img src="${pageContext.request.contextPath}/assets/images/baiviet/${baiviet.anhBaiViet}"
               alt="${baiviet.tieuDe}">

        </div>

      </c:if>

      <div class="news-detail-content">

        ${baiviet.noiDung}

      </div>

    </div>

  </section>

</main>

<jsp:include page="../layouts/Footer.jsp"/>