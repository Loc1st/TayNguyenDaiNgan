<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="../layouts/Header.jsp"/>

<link rel="stylesheet"
      href="${pageContext.request.contextPath}/assets/css/checkout.css">

<main class="cart-section">

  <div class="container-checkout">

    <form class="checkout-form"
          method="post"
          action="${pageContext.request.contextPath}/checkout">

      <h2 class="checkout-title">

        Thông tin giao hàng

      </h2>

      <label>

        Họ tên

      </label>

      <input type="text"
             value="${user.hoTen}"
             readonly>

      <label>

        Số điện thoại

      </label>

      <input type="text"
             value="${user.soDienThoai}"
             readonly>

      <label>

        Địa chỉ giao hàng

      </label>

      <textarea
              name="diachi"
              required>${user.diaChi}</textarea>

      <h3 style="margin-top:24px;">

        Phương thức thanh toán

      </h3>

      <label style="font-weight:400;">

        <input
                type="radio"
                name="phuongthuc"
                value="COD"
                checked>

        Thanh toán khi nhận hàng

      </label>

      <br><br>

      <input
              type="hidden"
              name="tongtien"
              value="${tongTien}">

      <button
              type="submit"
              class="checkout-btn">

        Xác nhận đặt hàng

      </button>

    </form>

  </div>

</main>

<jsp:include page="../layouts/Footer.jsp"/>