package com.amthuchue.controller;

import com.amthuchue.dao.NguoiDungDAO;
import com.amthuchue.model.NguoiDung;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/login")
public class LoginController extends HttpServlet {

    private final NguoiDungDAO nguoiDungDAO = new NguoiDungDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Hiển thị giao diện đăng nhập
        request.getRequestDispatcher("/views/dangnhap/DangNhap.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String taiKhoan = request.getParameter("tenDangNhap"); // Có thể là Tên, Email hoặc SĐT
        String matKhau = request.getParameter("matKhau");

        // Gọi DAO kiểm tra thông tin dưới DB
        NguoiDung user = nguoiDungDAO.kiemTraDangNhap(taiKhoan, matKhau);

        if (user != null) {
            // 1. Đăng nhập thành công -> Lưu thông tin người dùng vào Session
            HttpSession session = request.getSession();
            session.setAttribute("loggedInUser", user);

            // 2. Chuyển hướng người dùng (Ví dụ tạm thời chuyển tới trang Quản lý Sản phẩm Admin)
            // Sau này bạn có thể phân quyền Admin/User ở đây
            response.sendRedirect(request.getContextPath() + "/admin/products");
        } else {
            // Đăng nhập thất bại -> Trả về trang đăng nhập kèm lỗi
            request.setAttribute("errorMessage", "Tài khoản hoặc mật khẩu không chính xác!");
            request.getRequestDispatcher("/views/dangnhap/DangNhap.jsp").forward(request, response);
        }
    }
}