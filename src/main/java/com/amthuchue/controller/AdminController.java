package com.amthuchue.controller;

import com.amthuchue.dao.*;
import com.amthuchue.model.NguoiDung;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import com.amthuchue.model.SanPham;
import com.amthuchue.model.BaiViet;

import jakarta.servlet.annotation.MultipartConfig;

@WebServlet("/admin")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024,
        maxFileSize = 1024 * 1024 * 10,
        maxRequestSize = 1024 * 1024 * 20
)
public class AdminController extends HttpServlet {

    private final SanPhamDAO sanPhamDAO = new SanPhamDAO();
    private final BaiVietDAO baiVietDAO = new BaiVietDAO();
    private final DonHangDAO donHangDAO = new DonHangDAO();
    private final LienHeDAO lienHeDAO = new LienHeDAO();
    private final NguoiDungDAO nguoiDungDAO = new NguoiDungDAO();
    private final DanhMucDAO danhMucDAO = new DanhMucDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        NguoiDung user = (NguoiDung) session.getAttribute("user");
        System.out.println("===== ADMIN CHECK =====");
        System.out.println("UID: " + user.getUid());
        System.out.println("EMAIL: " + user.getEmail());
        System.out.println("VAITRO: " + user.getVaiTro());
        System.out.println("=======================");

        if (user.getVaiTro() != 1) {
            response.sendRedirect(request.getContextPath() + "/home");
            return;
        }

        String action = request.getParameter("action");

        if (action == null) {
            action = "qlsanpham";
        }

        System.out.println("GET ACTION = " + action);
        switch (action) {

            // =========================
            // QUẢN LÝ SẢN PHẨM
            // =========================
            case "qlsanpham":
                qlSanPham(request, response);
                break;

            case "addsanpham":
                addSanPham(request, response);
                break;

            case "editsanpham":
                editSanPham(request, response);
                break;

            case "deletesanpham":
                deleteSanPham(request, response);
                break;

            // =========================
            // QUẢN LÝ TIN TỨC
            // =========================
            case "qltintuc":
                qlTinTuc(request, response);
                break;

            case "addtintuc":
                addTinTuc(request, response);
                break;

            case "edittintuc":
                editTinTuc(request, response);
                break;

            case "deletetintuc":
                deleteTinTuc(request, response);
                break;

            // =========================
            // QUẢN LÝ ĐƠN HÀNG
            // =========================
            case "qldonhang":
                qlDonHang(request, response);
                break;

            case "orderDetail":
                orderDetail(request, response);
                break;

            // =========================
            // QUẢN LÝ LIÊN HỆ
            // =========================
            case "qllienhe":
                qlLienHe(request, response);
                break;

            // =========================
            // QUẢN LÝ TÀI KHOẢN
            // =========================
            case "qltaikhoan":
                qlTaiKhoan(request, response);
                break;

            default:
                response.sendRedirect(
                        request.getContextPath()
                                + "/admin?action=qlsanpham"
                );
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        if(action == null){
            response.sendRedirect(
                    request.getContextPath()
                            + "/admin?action=qlsanpham"
            );
            return;
        }

        switch (action){

            case "addsanpham":
                saveNewProduct(request,response);
                break;

            case "editsanpham":
                updateProduct(request,response);
                break;

            case "addtintuc":
                saveNewArticle(request,response);
                break;

            case "edittintuc":
                updateArticle(request,response);
                break;

            case "updatedonhang":
                updateDonHang(request,response);
                break;

            case "updatevaitro":
                updateVaiTro(request,response);
                break;

            case "updatelienhe":
                updateLienHe(request,response);
                break;

            default:
                response.sendRedirect(
                        request.getContextPath()
                                + "/admin?action=qlsanpham"
                );
                break;

        }
    }

// =====================================================
// SẢN PHẨM
// =====================================================

    private void qlSanPham(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute(
                "sanpham",
                sanPhamDAO.findAll()
        );

        request.getRequestDispatcher(
                "/WEB-INF/views/admin/admin-sanpham/qlsanpham.jsp"
        ).forward(request, response);
    }

    private void addSanPham(HttpServletRequest request,
                            HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute(
                "danhmuc",
                danhMucDAO.findAll()
        );

        request.getRequestDispatcher(
                "/WEB-INF/views/admin/admin-sanpham/addsanpham.jsp"
        ).forward(request, response);
    }

    private void editSanPham(HttpServletRequest request,
                             HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");

        request.setAttribute(
                "sanpham",
                sanPhamDAO.findById(id)
        );

        request.setAttribute(
                "danhmuc",
                danhMucDAO.findAll()
        );

        request.getRequestDispatcher(
                "/WEB-INF/views/admin/admin-sanpham/editsanpham.jsp"
        ).forward(request, response);
    }

    private void saveNewProduct(HttpServletRequest request,
                                HttpServletResponse response)
            throws IOException, ServletException {

        String fileName = "";

        Part filePart = request.getPart("anhsanpham");

        if(filePart != null &&
                filePart.getSize() > 0){

            fileName =
                    filePart.getSubmittedFileName();

            String uploadPath =
                    getServletContext().getRealPath("/")
                            + "assets/images/sanpham";

            java.io.File dir =
                    new java.io.File(uploadPath);

            if(!dir.exists()){
                dir.mkdirs();
            }

            filePart.write(
                    uploadPath
                            + java.io.File.separator
                            + fileName
            );
        }

        SanPham sp = new SanPham();

        sp.setMaSanPham(
                request.getParameter("masanpham")
        );

        sp.setTenSanPham(
                request.getParameter("tensanpham")
        );

        sp.setGiaBan(
                Double.parseDouble(
                        request.getParameter("giaban")
                )
        );

        sp.setMoTa(
                request.getParameter("mota")
        );

        sp.setAnhSanPham(fileName);

        sp.setMaDanhMuc(
                Integer.parseInt(
                        request.getParameter("madanhmuc")
                )
        );

        sp.setSoLuong(
                Integer.parseInt(
                        request.getParameter("soluong")
                )
        );

        sanPhamDAO.insert(sp);

        response.sendRedirect(
                request.getContextPath()
                        + "/admin?action=qlsanpham"
        );
    }

    private void updateProduct(HttpServletRequest request,
                               HttpServletResponse response)
            throws IOException, ServletException {

        String currentImage =
                request.getParameter(
                        "anhsanpham_current"
                );

        String fileName = currentImage;

        Part filePart =
                request.getPart("anhsanpham");

        if(filePart != null &&
                filePart.getSize() > 0){

            fileName =
                    filePart.getSubmittedFileName();

            String uploadPath =
                    getServletContext().getRealPath("/")
                            + "assets/images/sanpham";

            java.io.File dir =
                    new java.io.File(uploadPath);

            if(!dir.exists()){
                dir.mkdirs();
            }

            filePart.write(
                    uploadPath
                            + java.io.File.separator
                            + fileName
            );
        }

        SanPham sp = new SanPham();

        sp.setMaSanPham(
                request.getParameter("masanpham")
        );

        sp.setTenSanPham(
                request.getParameter("tensanpham")
        );

        sp.setGiaBan(
                Double.parseDouble(
                        request.getParameter("giaban")
                )
        );

        sp.setMoTa(
                request.getParameter("mota")
        );

        sp.setAnhSanPham(fileName);

        sp.setMaDanhMuc(
                Integer.parseInt(
                        request.getParameter("madanhmuc")
                )
        );

        sp.setSoLuong(
                Integer.parseInt(
                        request.getParameter("soluong")
                )
        );

        sanPhamDAO.update(sp);

        response.sendRedirect(
                request.getContextPath()
                        + "/admin?action=qlsanpham"
        );
    }

    private void deleteSanPham(HttpServletRequest request,
                               HttpServletResponse response)
            throws IOException {

        String id = request.getParameter("id");

        sanPhamDAO.delete(id);

        response.sendRedirect(
                request.getContextPath()
                        + "/admin?action=qlsanpham"
        );
    }

// =====================================================
// TIN TỨC
// =====================================================

    private void qlTinTuc(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute(
                "baiviet",
                baiVietDAO.findAll()
        );

        request.getRequestDispatcher(
                "/WEB-INF/views/admin/admin-tintuc/qltintuc.jsp"
        ).forward(request, response);
    }

    private void addTinTuc(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher(
                "/WEB-INF/views/admin/admin-tintuc/addtintuc.jsp"
        ).forward(request, response);
    }

    private void editTinTuc(HttpServletRequest request,
                            HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");

        request.setAttribute(
                "baiviet",
                baiVietDAO.findById(Integer.parseInt(id))
        );

        request.getRequestDispatcher(
                "/WEB-INF/views/admin/admin-tintuc/edittintuc.jsp"
        ).forward(request, response);
    }

    private void deleteTinTuc(HttpServletRequest request,
                              HttpServletResponse response)
            throws IOException {

        String id =
                request.getParameter("id");

        baiVietDAO.delete(
                Integer.parseInt(id)
        );

        response.sendRedirect(
                request.getContextPath()
                        + "/admin?action=qltintuc"
        );
    }

    private void saveNewArticle(HttpServletRequest request,
                                HttpServletResponse response)
            throws IOException, ServletException {

        String fileName = "";

        Part filePart =
                request.getPart("anhbaiviet");

        if(filePart != null &&
                filePart.getSize() > 0){

            fileName =
                    filePart.getSubmittedFileName();

            String uploadPath =
                    getServletContext().getRealPath("/")
                            + "assets/images/baiviet";

            java.io.File dir =
                    new java.io.File(uploadPath);

            if(!dir.exists()){
                dir.mkdirs();
            }

            filePart.write(
                    uploadPath
                            + java.io.File.separator
                            + fileName
            );
        }

        HttpSession session =
                request.getSession();

        NguoiDung user =
                (NguoiDung) session.getAttribute("user");

        BaiViet bv = new BaiViet();

        bv.setTieuDe(
                request.getParameter("tieude")
        );

        bv.setTomTat(
                request.getParameter("tomtat")
        );

        bv.setNoiDung(
                request.getParameter("noidung")
        );

        bv.setAnhBaiViet(fileName);

        bv.setNguoiDang(
                String.valueOf(user.getUid())
        );

        baiVietDAO.create(bv);

        response.sendRedirect(
                request.getContextPath()
                        + "/admin?action=qltintuc"
        );
    }

    private void updateArticle(HttpServletRequest request,
                               HttpServletResponse response)
            throws IOException, ServletException {

        String currentImage =
                request.getParameter(
                        "anhbaiviet_current"
                );

        String fileName = currentImage;

        Part filePart =
                request.getPart("anhbaiviet");

        if(filePart != null &&
                filePart.getSize() > 0){

            fileName =
                    filePart.getSubmittedFileName();

            String uploadPath =
                    getServletContext().getRealPath("/")
                            + "assets/images/baiviet";

            java.io.File dir =
                    new java.io.File(uploadPath);

            if(!dir.exists()){
                dir.mkdirs();
            }

            filePart.write(
                    uploadPath
                            + java.io.File.separator
                            + fileName
            );
        }

        BaiViet bv = new BaiViet();

        bv.setMaBaiViet(
                Integer.parseInt(
                        request.getParameter("id")
                )
        );

        bv.setTieuDe(
                request.getParameter("tieude")
        );

        bv.setTomTat(
                request.getParameter("tomtat")
        );

        bv.setNoiDung(
                request.getParameter("noidung")
        );

        bv.setAnhBaiViet(fileName);

        bv.setTrangThai(
                Integer.parseInt(
                        request.getParameter("trangthai")
                )
        );

        baiVietDAO.update(bv);

        response.sendRedirect(
                request.getContextPath()
                        + "/admin?action=qltintuc"
        );
    }

// =====================================================
// ĐƠN HÀNG
// =====================================================

    private void qlDonHang(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute(
                "donhang",
                donHangDAO.getAllOrders()
        );

        request.getRequestDispatcher(
                "/WEB-INF/views/admin/admin-donhang/qldonhang.jsp"
        ).forward(request, response);
    }

    private void orderDetail(HttpServletRequest request,
                             HttpServletResponse response)
            throws ServletException, IOException {

        int maDonHang =
                Integer.parseInt(
                        request.getParameter("id")
                );

        request.setAttribute(
                "order",
                donHangDAO.getOrderByIdForAdmin(maDonHang)
        );

        request.setAttribute(
                "orderDetails",
                donHangDAO.getOrderDetails(maDonHang)
        );

        request.getRequestDispatcher(
                "/WEB-INF/views/admin/admin-donhang/order_detail.jsp"
        ).forward(request, response);
    }

    private void updateDonHang(HttpServletRequest request,
                               HttpServletResponse response)
            throws IOException {

        int maDonHang =
                Integer.parseInt(
                        request.getParameter("madonhang")
                );

        int trangThai =
                Integer.parseInt(
                        request.getParameter("trangthai")
                );

        boolean success =
                donHangDAO.updateStatus(
                        maDonHang,
                        trangThai
                );

        HttpSession session =
                request.getSession();

        if(success){

            session.setAttribute(
                    "success",
                    "Cập nhật trạng thái thành công!"
            );

        }else{

            session.setAttribute(
                    "error",
                    "Cập nhật trạng thái thất bại!"
            );
        }

        response.sendRedirect(
                request.getContextPath()
                        + "/admin?action=qldonhang"
        );
    }



// =====================================================
// LIÊN HỆ
// =====================================================

    private void qlLienHe(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute(
                "lienhe",
                lienHeDAO.findAll()
        );

        request.getRequestDispatcher(
                "/WEB-INF/views/admin/admin-lienhe/lienhe.jsp"
        ).forward(request, response);
    }

    private void updateLienHe(HttpServletRequest request,
                              HttpServletResponse response)
            throws IOException {

        int maLienHe =
                Integer.parseInt(
                        request.getParameter("malienhe")
                );

        int trangThai =
                Integer.parseInt(
                        request.getParameter("trangthai")
                );

        lienHeDAO.updateTrangThai(
                maLienHe,
                trangThai
        );

        response.sendRedirect(
                request.getContextPath()
                        + "/admin?action=qllienhe"
        );
    }

// =====================================================
// TÀI KHOẢN
// =====================================================

    private void qlTaiKhoan(HttpServletRequest request,
                            HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute(
                "taikhoan",
                nguoiDungDAO.getAll()
        );

        request.getRequestDispatcher(
                "/WEB-INF/views/admin/admin-taikhoan/taikhoan.jsp"
        ).forward(request, response);
    }

    private void updateVaiTro(HttpServletRequest request,
                              HttpServletResponse response)
            throws IOException {

        int uid =
                Integer.parseInt(
                        request.getParameter("uid")
                );

        int vaiTro =
                Integer.parseInt(
                        request.getParameter("vaitro")
                );

        nguoiDungDAO.updateVaiTro(
                uid,
                vaiTro
        );

        response.sendRedirect(
                request.getContextPath()
                        + "/admin?action=qltaikhoan"
        );
    }

}
