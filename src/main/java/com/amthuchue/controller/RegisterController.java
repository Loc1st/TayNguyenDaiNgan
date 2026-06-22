package com.amthuchue.controller;

import com.amthuchue.dao.NguoiDungDAO;
import com.amthuchue.model.NguoiDung;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "RegisterController", value = "/register")
public class RegisterController extends HttpServlet {
    private NguoiDungDAO nguoiDungDAO = new NguoiDungDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Forward tới trang đăng ký
        request.getRequestDispatcher("/WEB-INF/views/user/Register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        // Ánh xạ dữ liệu từ form
        String hoTen = request.getParameter("tenDangNhap"); // Form thiết kế ô Tên đăng nhập là Họ tên
        String email = request.getParameter("email");
        String matKhau = request.getParameter("matKhau");
        String soDienThoai = request.getParameter("soDienThoai");
        String diaChi = request.getParameter("diaChi");

        // Tạo đối tượng NguoiDung
        NguoiDung newUser = new NguoiDung();
        newUser.setHoTen(hoTen);
        // Tự động tạo tenDangNhap từ email (phần trước chữ @)
        newUser.setTenDangNhap(email != null && email.contains("@") ? email.split("@")[0] : soDienThoai);
        newUser.setEmail(email);
        newUser.setMatKhau(matKhau);
        newUser.setSoDienThoai(soDienThoai);
        newUser.setDiaChi(diaChi);
        newUser.setVaiTro(0); // Mặc định là User thường

        // Kiểm tra tồn tại và lưu vào DB
        if (nguoiDungDAO.checkExist(email, soDienThoai)) {
            request.setAttribute("errorMessage", "Email hoặc số điện thoại đã được sử dụng!");
            request.getRequestDispatcher("/WEB-INF/views/user/Register.jsp").forward(request, response);
            return;
        }

        boolean isSuccess = nguoiDungDAO.insert(newUser);

        if (isSuccess) {
            request.setAttribute("successMessage", "Đăng ký thành công! Vui lòng đăng nhập.");
            request.getRequestDispatcher("/WEB-INF/views/user/DangNhap.jsp").forward(request, response);
        } else {
            request.setAttribute("errorMessage", "Có lỗi xảy ra, vui lòng thử lại!");
            request.getRequestDispatcher("/WEB-INF/views/user/Register.jsp").forward(request, response);
        }
    }
}