<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<jsp:include page="../layouts/Header.jsp"/>

<link rel="stylesheet"
      href="${pageContext.request.contextPath}/assets/css/success.css">

<main class="success-section">

    <div class="success-card">

        <div class="success-icon">
            🎉
        </div>

        <div class="success-title">
            Đặt hàng thành công!
        </div>

        <div class="success-message">

            <%
                String success =
                        (String) session.getAttribute("success");

                if(success != null){
                    out.print(success);
                    session.removeAttribute("success");
                }else{
                    out.print("Cảm ơn bạn đã đặt hàng!");
                }
            %>

        </div>

        <a href="${pageContext.request.contextPath}/products"
           class="btn-continue">

            ← Tiếp tục mua sắm

        </a>

    </div>

</main>

<jsp:include page="../layouts/Footer.jsp"/>