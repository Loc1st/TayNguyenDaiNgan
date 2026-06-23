package com.amthuchue.controller;

import com.amthuchue.dao.DanhGiaDAO;
import com.amthuchue.dao.SanPhamDAO;
import com.amthuchue.model.DanhGia;
import com.amthuchue.model.SanPham;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;
import java.util.Map;

@WebServlet("/products")
public class SanPhamController extends HttpServlet {

    private final SanPhamDAO sanPhamDAO = new SanPhamDAO();
    private final DanhGiaDAO danhGiaDAO = new DanhGiaDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        // ======================
        // Chi tiết sản phẩm
        // ======================
        if ("detail".equals(action)) {

            String maSanPham = request.getParameter("id");

            SanPham sanPham = sanPhamDAO.findById(maSanPham);

            Map<String, Object> thongKe =
                    danhGiaDAO.thongKe(maSanPham);

            List<DanhGia> reviews =
                    danhGiaDAO.getBySanPham(maSanPham);

            request.setAttribute("sanpham", sanPham);
            request.setAttribute("thongKe", thongKe);
            request.setAttribute("reviews", reviews);

            request.getRequestDispatcher(
                            "/WEB-INF/views/sanpham/ChiTietSanPham.jsp")
                    .forward(request, response);

            return;
        }

        // ======================
        // Danh sách sản phẩm
        // ======================
        List<SanPham> products;

        String keyword = request.getParameter("search");

        if (keyword != null && !keyword.trim().isEmpty()) {

            products = sanPhamDAO.search(keyword);

            request.setAttribute("search", keyword);

        } else {

            products = sanPhamDAO.findAll();

        }

        request.setAttribute("products", products);

        request.getRequestDispatcher(
                        "/WEB-INF/views/sanpham/SanPham.jsp")
                .forward(request, response);
    }
}