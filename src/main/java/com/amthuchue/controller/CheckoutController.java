package com.amthuchue.controller;

import com.amthuchue.dao.CheckoutDAO;
import com.amthuchue.model.CartItem;
import com.amthuchue.model.NguoiDung;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.Collection;
import java.util.Map;

@WebServlet("/checkout")
public class CheckoutController extends HttpServlet {

    private final CheckoutDAO checkoutDAO = new CheckoutDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("success".equals(action)) {

            request.getRequestDispatcher(
                            "/WEB-INF/views/donhang/Success.jsp")
                    .forward(request, response);

            return;
        }

        HttpSession session = request.getSession();

        NguoiDung user =
                (NguoiDung) session.getAttribute("user");

        if (user == null) {

            response.sendRedirect(request.getContextPath() + "/login");

            return;
        }

        Map<String, CartItem> cart =
                (Map<String, CartItem>) session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {

            response.sendRedirect(request.getContextPath() + "/cart");

            return;
        }

        double tongTien = 0;

        for (CartItem item : cart.values()) {

            tongTien += item.getThanhTien();

        }

        tongTien += 25000;

        request.setAttribute("user", user);
        request.setAttribute("cart", cart.values());
        request.setAttribute("tongTien", tongTien);

        request.getRequestDispatcher(
                        "/WEB-INF/views/donhang/Checkout.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        NguoiDung user = (NguoiDung) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        Map<String, CartItem> cart =
                (Map<String, CartItem>) session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }

        String diaChi = request.getParameter("diachi");
        String phuongThuc = request.getParameter("phuongthuc");

        checkoutDAO.checkout(
                user.getUid(),
                cart.values(),
                diaChi,
                phuongThuc
        );

        session.removeAttribute("cart");

        session.setAttribute(
                "success",
                "Đơn hàng của bạn đã được ghi nhận!"
        );

        response.sendRedirect(
                request.getContextPath()
                        + "/checkout?action=success");
    }

}