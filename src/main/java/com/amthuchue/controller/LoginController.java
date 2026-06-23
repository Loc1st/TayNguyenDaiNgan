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

@WebServlet(name = "LoginController", value = "/login")
public class LoginController extends HttpServlet {
    private NguoiDungDAO nguoiDungDAO = new NguoiDungDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Forward tới trang đăng nhập
        request.getRequestDispatcher("/WEB-INF/views/user/DangNhap.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Lấy dữ liệu từ form (name="tenDangNhap" dùng chung cho email/sđt theo thiết kế form của bạn)
        String contact = request.getParameter("tenDangNhap");
        String matKhau = request.getParameter("matKhau");

        // Gọi DAO để kiểm tra đăng nhập (Bạn cần viết hàm checkLogin trong NguoiDungDAO kiểm tra email/sđt/tendangnhap)
        NguoiDung user = nguoiDungDAO.checkLogin(contact, matKhau);

        if (user != null) {

            System.out.println("LOGIN OK");
            System.out.println("ROLE = " + user.getVaiTro());

            HttpSession session = request.getSession();
            session.setAttribute("user", user);

            if (user.getVaiTro() == 1) {

                    System.out.println("GO ADMIN");

                response.sendRedirect(
                        request.getContextPath()
                                + "/"
                );

            } else {

                System.out.println("GO USER");

                response.sendRedirect(
                        request.getContextPath()
                                + "/"
                );
            }

        } else {

            System.out.println("LOGIN FAIL");

            request.setAttribute(
                    "errorMessage",
                    "Sai thông tin đăng nhập hoặc mật khẩu!"
            );

            request.getRequestDispatcher(
                    "/WEB-INF/views/user/DangNhap.jsp"
            ).forward(request, response);
        }
    }
}