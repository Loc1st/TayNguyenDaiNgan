<%@ page contentType="text/html;charset=UTF-8"%>
<%@ page isELIgnored="false"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<h3>Đánh giá sản phẩm</h3>

<p>
  ⭐ ${thongKe.tb}/5
  (${thongKe.tong} đánh giá)
</p>

<!-- Nếu đã đăng nhập -->
<c:if test="${not empty sessionScope.user}">

  <form action="${pageContext.request.contextPath}/review"
        method="post">

    <input type="hidden"
           name="masanpham"
           value="${sanpham.maSanPham}">

    <label>Số sao:</label>

    <select name="sosao">
      <option value="5">⭐⭐⭐⭐⭐</option>
      <option value="4">⭐⭐⭐⭐</option>
      <option value="3">⭐⭐⭐</option>
      <option value="2">⭐⭐</option>
      <option value="1">⭐</option>
    </select>

    <br><br>

    <textarea name="noidung"
              placeholder="Nhận xét của bạn"></textarea>

    <br><br>

    <button type="submit">
      Gửi đánh giá
    </button>

  </form>

</c:if>

<!-- Nếu chưa đăng nhập -->
<c:if test="${empty sessionScope.user}">

  <p>
    <a href="${pageContext.request.contextPath}/login">
      Đăng nhập để đánh giá
    </a>
  </p>

</c:if>

<hr>

<!-- Danh sách đánh giá -->
<c:forEach var="dg" items="${reviews}">

  <div class="review-item">

    <div class="review-author">
      <strong>${dg.hoTen}</strong>
    </div>

    <div class="review-rating">
      ⭐ ${dg.soSao}/5
    </div>

    <div class="review-content">
        ${dg.noiDung}
    </div>

    <hr>

  </div>

</c:forEach>