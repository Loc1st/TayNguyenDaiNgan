package com.amthuchue.controller;

import com.amthuchue.dao.BaiVietDAO;
import com.amthuchue.model.BaiViet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/news")
public class TinTucController extends HttpServlet {

    private final BaiVietDAO baiVietDAO = new BaiVietDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        // ==========================
        // CHI TIẾT BÀI VIẾT
        // ==========================
        if ("detail".equals(action)) {

            String id = request.getParameter("id");

            if (id != null) {

                BaiViet baiViet = baiVietDAO.findById(Integer.parseInt(id));

                request.setAttribute("baiviet", baiViet);

                request.getRequestDispatcher("/WEB-INF/views/tintuc/ChiTiet.jsp")
                        .forward(request, response);

                return;
            }
        }

        // ==========================
        // DANH SÁCH BÀI VIẾT
        // ==========================

        List<BaiViet> list = baiVietDAO.findAllPublic();

        request.setAttribute("danhsach", list);

        request.getRequestDispatcher("/WEB-INF/views/tintuc/TinTuc.jsp")
                .forward(request, response);
    }
}