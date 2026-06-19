package com.amthuchue.controller;

import com.amthuchue.dao.NguoiDungDAO;
import com.amthuchue.model.NguoiDung;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.UUID;

@WebServlet("/register")
public class RegisterController extends HttpServlet {

    private final NguoiDungDAO nguoiDungDAO = new NguoiDungDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Đã xóa chữ /webapp
        request.getRequestDispatcher("/views/dangky/Register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String tenDangNhap = request.getParameter("tenDangNhap");
        String email = request.getParameter("email");
        String matKhau = request.getParameter("matKhau");
        String soDienThoai = request.getParameter("soDienThoai");
        String diaChi = request.getParameter("diaChi");

        if (nguoiDungDAO.kiemTraTonTai(tenDangNhap, email)) {
            request.setAttribute("errorMessage", "Tên đăng nhập hoặc Email đã được sử dụng!");
            // Đã xóa chữ /webapp
            request.getRequestDispatcher("/views/dangky/Register.jsp").forward(request, response);
            return;
        }

        String id = UUID.randomUUID().toString().substring(0, 30);
        NguoiDung newUser = new NguoiDung(id, tenDangNhap, matKhau, email, soDienThoai, diaChi);
        boolean isSuccess = nguoiDungDAO.themNguoiDung(newUser);

        if (isSuccess) {
            request.setAttribute("successMessage", "Đăng ký thành công! Vui lòng đăng nhập.");
            // Đã sửa lại đường dẫn đầy đủ, thêm thư mục dangnhap
            request.getRequestDispatcher("/views/dangnhap/DangNhap.jsp").forward(request, response);
        } else {
            request.setAttribute("errorMessage", "Đã xảy ra lỗi hệ thống. Vui lòng thử lại sau!");
            // Đã sửa lại đường dẫn đầy đủ, thêm thư mục dangky
            request.getRequestDispatcher("/views/dangky/Register.jsp").forward(request, response);
        }
    }
}