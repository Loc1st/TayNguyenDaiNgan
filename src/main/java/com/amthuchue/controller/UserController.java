package com.amthuchue.controller;

import com.amthuchue.dao.DonHangDAO;
import com.amthuchue.dao.NguoiDungDAO;
import com.amthuchue.model.ChiTietDonHang;
import com.amthuchue.model.DonHang;
import com.amthuchue.model.NguoiDung;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

// Map nhiều đường dẫn vào chung 1 Controller
@WebServlet(name = "UserController", urlPatterns = {"/user/profile", "/user/orders", "/user/order/detail"})
public class UserController extends HttpServlet {
    private NguoiDungDAO nguoiDungDAO = new NguoiDungDAO();
    private DonHangDAO donHangDAO = new DonHangDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        NguoiDung user = (NguoiDung) session.getAttribute("user");

        // Yêu cầu đăng nhập mới được xem các trang này
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String path = request.getServletPath();

        try {
            switch (path) {
                case "/user/profile":
                    // Lấy dữ liệu mới nhất từ DB
                    NguoiDung currentUser = nguoiDungDAO.findById(user.getUid());
                    request.setAttribute("user", currentUser);
                    request.getRequestDispatcher("/WEB-INF/views/user/Profile.jsp").forward(request, response);
                    break;

                case "/user/orders":
                    // Lấy danh sách đơn hàng
                    List<DonHang> orders = donHangDAO.getOrdersByUserId(user.getUid());
                    request.setAttribute("orders", orders);
                    request.getRequestDispatcher("/WEB-INF/views/user/Order.jsp").forward(request, response);
                    break;

                case "/user/order/detail":
                    // Lấy chi tiết 1 đơn hàng
                    String idParam = request.getParameter("id");
                    if (idParam == null || idParam.isEmpty()) {
                        response.sendRedirect(request.getContextPath() + "/user/orders");
                        return;
                    }

                    int maDonHang = Integer.parseInt(idParam);
                    DonHang order = donHangDAO.getOrderById(maDonHang, user.getUid());
                    List<ChiTietDonHang> orderDetails = donHangDAO.getOrderDetails(maDonHang);

                    if (order == null) {
                        response.sendRedirect(request.getContextPath() + "/user/orders");
                        return;
                    }

                    request.setAttribute("order", order);
                    request.setAttribute("orderDetails", orderDetails);
                    request.getRequestDispatcher("/WEB-INF/views/user/Orders_detail.jsp").forward(request, response);
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/user/orders");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String path = request.getServletPath();

        // Xử lý Cập nhật Profile
        if ("/user/profile".equals(path)) {
            HttpSession session = request.getSession();
            NguoiDung user = (NguoiDung) session.getAttribute("user");

            if (user == null) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }

            String hoTen = request.getParameter("hoTen");
            String email = request.getParameter("email");
            String soDienThoai = request.getParameter("soDienThoai");
            String diaChi = request.getParameter("diaChi");

            // Update dữ liệu
            user.setHoTen(hoTen);
            user.setEmail(email);
            user.setSoDienThoai(soDienThoai);
            user.setDiaChi(diaChi);

            boolean isUpdated = nguoiDungDAO.update(user);

            if (isUpdated) {
                session.setAttribute("user", user); // Làm mới session
                session.setAttribute("success", "Cập nhật thông tin thành công!");
            } else {
                session.setAttribute("error", "Lỗi cập nhật. Vui lòng thử lại!");
            }

            // Redirect để tránh lỗi resubmit form khi reload trang (Post/Redirect/Get pattern)
            response.sendRedirect(request.getContextPath() + "/user/profile");
        }
    }
}