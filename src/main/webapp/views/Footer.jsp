<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<style>
    :root {
        --text-dark: #4b3014;
    }

    .footer-custom {
        background: linear-gradient(135deg, #ffffff 0%, #fffbf0 50%, #fef3e2 100%);
        box-shadow: 0 -8px 20px rgba(120, 53, 15, 0.2);
        border-top: 2px solid rgba(120, 53, 15, 0.4);
        color: var(--text-dark);
        margin-top: auto;
        /* Giúp footer luôn nằm ở cuối trang */
    }

    .footer-logo {
        border-radius: 50%;
        border: 3px solid #78350f;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
        transition: transform 0.3s ease;
    }

    .footer-logo:hover {
        transform: scale(1.1);
    }

    .footer-title {
        font-weight: 700;
        color: #78350f;
        letter-spacing: 0.5px;
    }

    .footer-text {
        font-size: 0.94rem;
        color: var(--text-dark);
        line-height: 1.6;
    }

    .footer-heading {
        font-weight: 700;
        color: #78350f;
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
        background: linear-gradient(90deg, #fbbf24, #d97706);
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
        color: var(--text-dark);
        transition: all 0.3s ease;
        position: relative;
    }

    .footer-links a:hover {
        color: #d97706;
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
        color: #d97706;
        width: 18px;
        text-align: center;
    }

    .footer-social a {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        width: 40px;
        height: 40px;
        margin-right: 12px;
        font-size: 1.35rem;
        color: #78350f;
        background: #fff;
        border-radius: 50%;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        transition: all 0.4s ease;
    }

    .footer-social a:hover {
        transform: translateY(-5px) scale(1.1);
        background: linear-gradient(135deg, #fbbf24, #d97706);
        color: white !important;
        box-shadow: 0 8px 20px rgba(217, 119, 6, 0.4);
    }

    .footer-line {
        border-color: rgba(120, 53, 15, 0.3);
        margin: 2.5rem 0 1.5rem;
    }

    .footer-copy {
        font-size: 0.9rem;
        color: #78350f;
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
                    <img src="${pageContext.request.contextPath}/views/logo-img/logo.png" alt="Ẩm Thực Huế" width="60" class="footer-logo">
                    <h5 class="mb-0 footer-title">Ẩm Thực Huế</h5>
                </div>
                <p class="footer-text">
                    Đặc sản Huế chuẩn vị truyền thống – chất lượng – an toàn – giao hàng nhanh chóng toàn quốc.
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
            © 2025 <strong>Ẩm Thực Huế</strong>. Tất cả quyền được bảo lưu.
        </div>
    </div>
</footer>