<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<style>
    :root {
        --text-dark: #4b3014;
    }

    .footer-custom {
        background: linear-gradient(
                135deg,
                #0b3d2e 0%,
                #146c43 55%,
                #1f8a5b 100%
        );

        box-shadow:
                0 -8px 20px rgba(0,0,0,.25);
        border-top: 2px solid #d4af37;
        color: #f7f3e9;
        margin-top: auto;
        /* Giúp footer luôn nằm ở cuối trang */
    }

    .footer-logo {
        border-radius: 50%;
        border: 3px solid #d4af37;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
        transition: transform 0.3s ease;
    }

    .footer-logo:hover {
        transform: scale(1.1);
    }

    .footer-title {
        font-weight: 700;
        color: #f0c75e;
        letter-spacing: 0.5px;
    }

    .footer-text {
        font-size: 0.94rem;
        color: #e8e3d7;
        line-height: 1.6;
    }

    .footer-heading {
        font-weight: 700;
        color: #f0c75e;
        margin-bottom: 1.2rem;
        position: relative;
        display: inline-block;
    }

    .footer-heading::after {
        content: "";
        position: absolute;
        bottom: -8px;
        left: 0;
        width: 45px;
        height: 4px;
        background: linear-gradient(
                90deg,
                #d4af37,
                #f0c75e
        );
        border-radius: 3px;
    }

    .footer-links,
    .footer-contact {
        list-style: none;
        padding: 0;
        margin: 0;
    }

    .footer-links li,
    .footer-contact li {
        margin-bottom: 0.75rem;
        font-size: 0.94rem;
    }

    .footer-links a {
        text-decoration: none;
        color: #e8e3d7;
        transition: all 0.3s ease;
        position: relative;
    }

    .footer-links a:hover {
        color: #f0c75e;
        padding-left: 8px;
    }

    .footer-links a::before {
        content: "→";
        position: absolute;
        left: 0;
        opacity: 0;
        transition: all 0.3s ease;
    }

    .footer-links a:hover::before {
        opacity: 1;
        left: -12px;
    }

    .footer-contact i {
        margin-right: 10px;
        color: #f0c75e;
        width: 18px;
        text-align: center;
    }

    .footer-social a {

        color: #f0c75e;

        background: rgba(255,255,255,.08);

        border: 1px solid rgba(212,175,55,.35);

        backdrop-filter: blur(8px);
    }

    .footer-social a:hover {

        background: linear-gradient(
                135deg,
                #d4af37,
                #f0c75e
        );

        color: #0b3d2e !important;

        transform:
                translateY(-5px)
                scale(1.1);
    }

    .footer-line {
        border-color: rgba(120, 53, 15, 0.3);
        margin: 2.5rem 0 1.5rem;
    }

    .footer-copy {
        font-size: 0.9rem;
        color: #d9d9d9;
        font-weight: 500;
    }

    @media (max-width: 768px) {
        .footer-heading::after {
            width: 35px;
            height: 3px;
        }
        .footer-social a {
            width: 36px;
            height: 36px;
            font-size: 1.2rem;
        }
    }
</style>

<footer class="footer-custom">
    <div class="container py-5">
        <div class="row gy-5">

            <div class="col-lg-3 col-md-6">
                <div class="d-flex align-items-center gap-3 mb-4">
                    <img src="${pageContext.request.contextPath}/assets/images/logo-img/logo.png" alt="Tây Nguyên Đại Ngàn" width="60" class="footer-logo">
                    <h5 class="mb-0 footer-title">Tây Nguyên Đại Ngàn</h5>
                </div>
                <p class="footer-text">
                    Đặc sản Tây Nguyên chuẩn vị truyền thống người đồng bào vùng cao – chất lượng – an toàn – giao hàng nhanh chóng toàn quốc.
                </p>
            </div>

            <div class="col-lg-3 col-md-6">
                <h5 class="footer-heading">Khám phá</h5>
                <ul class="footer-links">
                    <li><a href="${pageContext.request.contextPath}/">Trang chủ</a></li>
                    <li><a href="${pageContext.request.contextPath}/gioi-thieu">Giới thiệu</a></li>
                    <li><a href="${pageContext.request.contextPath}/san-pham">Sản phẩm</a></li>
                    <li><a href="${pageContext.request.contextPath}/tin-tuc">Tin tức & Blog</a></li>
                    <li><a href="${pageContext.request.contextPath}/lien-he">Liên hệ</a></li>
                </ul>
            </div>

            <div class="col-lg-3 col-md-6">
                <h5 class="footer-heading">Hỗ trợ khách hàng</h5>
                <ul class="footer-links">
                    <li><a href="#">Chính sách đổi trả</a></li>
                    <li><a href="#">Chính sách bảo mật</a></li>
                    <li><a href="#">Điều khoản dịch vụ</a></li>
                    <li><a href="#">Hướng dẫn mua hàng</a></li>
                    <li><a href="#">Câu hỏi thường gặp</a></li>
                </ul>
            </div>

            <div class="col-lg-3 col-md-6">
                <h5 class="footer-heading">Liên hệ với chúng tôi</h5>
                <ul class="footer-contact">
                    <li><i class="bi bi-geo-alt-fill"></i> 123 Nguyễn Huệ, TP. Huế</li>
                    <li><i class="bi bi-telephone-fill"></i> 0234 382 9999</li>
                    <li><i class="bi bi-envelope-fill"></i> amthuchue@gmail.com</li>
                    <li><i class="bi bi-clock-fill"></i> 8:00 - 21:00 hàng ngày</li>
                </ul>

                <div class="footer-social mt-4">
                    <a href="#" aria-label="Facebook"><i class="bi bi-facebook"></i></a>
                    <a href="#" aria-label="Instagram"><i class="bi bi-instagram"></i></a>
                    <a href="#" aria-label="YouTube"><i class="bi bi-youtube"></i></a>
                    <a href="#" aria-label="TikTok"><i class="bi bi-tiktok"></i></a>
                </div>
            </div>

        </div>

        <hr class="footer-line">

        <div class="text-center footer-copy">
            © 2025 <strong>Tây Nguyên Đại Ngàn</strong>. Tất cả quyền được bảo lưu.
        </div>
    </div>
</footer>