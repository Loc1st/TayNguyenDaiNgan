package com.amthuchue.controller;

import com.amthuchue.dao.DanhGiaDAO;
import com.amthuchue.model.DanhGia;
import com.amthuchue.model.NguoiDung;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/review")
public class DanhGiaController extends HttpServlet {

    private final DanhGiaDAO dao = new DanhGiaDAO();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession();

        NguoiDung user =
                (NguoiDung) session.getAttribute("user");

        if (user == null) {

            response.sendRedirect(
                    request.getContextPath()+"/login");

            return;
        }

        DanhGia dg = new DanhGia();

        dg.setMaSanPham(
                request.getParameter("masanpham"));

        dg.setNguoiDungId(
                user.getUid());

        dg.setSoSao(
                Integer.parseInt(
                        request.getParameter("sosao")));

        dg.setNoiDung(
                request.getParameter("noidung"));

        dao.save(dg);

        response.sendRedirect(
                request.getContextPath()
                        +"/products?action=detail&id="
                        +dg.getMaSanPham());

    }

}