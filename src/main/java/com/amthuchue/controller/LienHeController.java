package com.amthuchue.controller;

import com.amthuchue.dao.LienHeDAO;
import com.amthuchue.model.LienHe;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/contact")
public class LienHeController extends HttpServlet {

    private final LienHeDAO lienHeDAO = new LienHeDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher(
                "/WEB-INF/views/lienhe/LienHe.jsp"
        ).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String hoTen = request.getParameter("name");
        String soDienThoai = request.getParameter("phone");
        String email = request.getParameter("email");
        String chuDe = request.getParameter("subject");
        String noiDung = request.getParameter("message");

        // Validate giống PHP
        if (hoTen == null || hoTen.trim().isEmpty()
                || soDienThoai == null || soDienThoai.trim().isEmpty()
                || noiDung == null || noiDung.trim().isEmpty()) {

            request.setAttribute(
                    "error",
                    "Vui lòng nhập đầy đủ thông tin bắt buộc"
            );

            request.getRequestDispatcher(
                    "/WEB-INF/views/lienhe/LienHe.jsp"
            ).forward(request, response);

            return;
        }

        LienHe lienHe = new LienHe();

        lienHe.setHoTen(hoTen);
        lienHe.setSoDienThoai(soDienThoai);
        lienHe.setEmail(email);
        lienHe.setChuDe(chuDe);
        lienHe.setNoiDung(noiDung);

        lienHeDAO.insert(lienHe);

        response.sendRedirect(
                request.getContextPath()
                        + "/contact?success=1"
        );
    }
}