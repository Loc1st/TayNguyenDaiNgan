package com.amthuchue.controller;

import com.amthuchue.dao.SanPhamDAO;
import com.amthuchue.model.CartItem;
import com.amthuchue.model.SanPham;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.Collection;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/cart")
public class CartController extends HttpServlet {

    private final SanPhamDAO sanPhamDAO = new SanPhamDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action == null) {
            action = "index";
        }

        switch (action) {

            case "add":
                add(request, response);
                break;

            case "plus":
                plus(request, response);
                break;

            case "minus":
                minus(request, response);
                break;

            case "remove":
                remove(request, response);
                break;

            case "clear":
                clear(request, response);
                break;

            default:
                index(request, response);
        }
    }

    @SuppressWarnings("unchecked")
    private Map<String, CartItem> getCart(HttpSession session) {

        Map<String, CartItem> cart =
                (Map<String, CartItem>) session.getAttribute("cart");

        if (cart == null) {
            cart = new HashMap<>();
            session.setAttribute("cart", cart);
        }

        return cart;
    }

    private void index(HttpServletRequest request,
                       HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        Map<String, CartItem> cart = getCart(session);

        Collection<CartItem> items = cart.values();

        double tongTien = 0;
        int tongSoLuong = 0;

        for (CartItem item : items) {

            tongTien += item.getThanhTien();

            tongSoLuong += item.getSoLuong();
        }

        double phiShip = cart.isEmpty() ? 0 : 25000;

        double thanhToan = tongTien + phiShip;

        request.setAttribute("cart", items);

        request.setAttribute("tongTien", tongTien);

        request.setAttribute("tongSoLuong", tongSoLuong);

        request.setAttribute("phiShip", phiShip);

        request.setAttribute("thanhToan", thanhToan);

        request.getRequestDispatcher("/WEB-INF/views/giohang/GioHang.jsp")
                .forward(request, response);
    }

    private void add(HttpServletRequest request,
                     HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession();

        Map<String, CartItem> cart = getCart(session);

        String maSanPham = request.getParameter("id");

        int soLuong = 1;

        SanPham sp = sanPhamDAO.findById(maSanPham);

        if (sp == null) {

            response.sendRedirect(request.getContextPath() + "/products");

            return;
        }

        if (cart.containsKey(maSanPham)) {

            CartItem item = cart.get(maSanPham);

            item.setSoLuong(item.getSoLuong() + soLuong);

        } else {

            CartItem item = new CartItem(

                    sp.getMaSanPham(),

                    sp.getTenSanPham(),

                    sp.getGiaBan(),

                    sp.getAnhSanPham(),

                    soLuong

            );

            cart.put(maSanPham, item);

        }

        response.sendRedirect(request.getContextPath() + "/cart");
    }

    private void plus(HttpServletRequest request,
                      HttpServletResponse response)
            throws IOException {

        Map<String, CartItem> cart = getCart(request.getSession());

        String id = request.getParameter("id");

        if (cart.containsKey(id)) {

            CartItem item = cart.get(id);

            item.setSoLuong(item.getSoLuong() + 1);

        }

        response.sendRedirect(request.getContextPath() + "/cart");
    }

    private void minus(HttpServletRequest request,
                       HttpServletResponse response)
            throws IOException {

        Map<String, CartItem> cart = getCart(request.getSession());

        String id = request.getParameter("id");

        if (cart.containsKey(id)) {

            CartItem item = cart.get(id);

            if (item.getSoLuong() > 1) {

                item.setSoLuong(item.getSoLuong() - 1);

            }
        }

        response.sendRedirect(request.getContextPath() + "/cart");
    }

    private void remove(HttpServletRequest request,
                        HttpServletResponse response)
            throws IOException {

        Map<String, CartItem> cart = getCart(request.getSession());

        cart.remove(request.getParameter("id"));

        response.sendRedirect(request.getContextPath() + "/cart");
    }

    private void clear(HttpServletRequest request,
                       HttpServletResponse response)
            throws IOException {

        request.getSession().removeAttribute("cart");

        response.sendRedirect(request.getContextPath() + "/cart");
    }

}