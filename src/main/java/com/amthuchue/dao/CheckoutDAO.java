package com.amthuchue.dao;

import com.amthuchue.model.CartItem;
import com.amthuchue.util.DBConnection;

import java.sql.*;
import java.util.Collection;

public class CheckoutDAO {

    public void checkout(int uid,
                         Collection<CartItem> cart,
                         String diaChi,
                         String phuongThuc) {

        Connection conn = null;

        try {

            conn = DBConnection.getConnection();

            conn.setAutoCommit(false);

            double tongTien = 0;

            for (CartItem item : cart) {
                tongTien += item.getThanhTien();
            }

            tongTien += 25000;

            String sqlDonHang =
                    "INSERT INTO donhang " +
                            "(manguoidung, tongtien, diachigiaohang, phuongthucthanhtoan) " +
                            "VALUES (?,?,?,?)";

            PreparedStatement ps =
                    conn.prepareStatement(
                            sqlDonHang,
                            Statement.RETURN_GENERATED_KEYS
                    );

            ps.setInt(1, uid);
            ps.setDouble(2, tongTien);
            ps.setString(3, diaChi);
            ps.setString(4, phuongThuc);

            ps.executeUpdate();

            ResultSet rs = ps.getGeneratedKeys();

            int maDonHang = 0;

            if (rs.next()) {
                maDonHang = rs.getInt(1);
            }

            String sqlChiTiet =
                    "INSERT INTO chitietdonhang " +
                            "(madonhang, masanpham, soluong, dongia, tongtien) " +
                            "VALUES (?,?,?,?,?)";

            PreparedStatement psCT =
                    conn.prepareStatement(sqlChiTiet);

            for (CartItem item : cart) {

                psCT.setInt(1, maDonHang);

                psCT.setString(2, item.getMaSanPham());

                psCT.setInt(3, item.getSoLuong());

                psCT.setDouble(4, item.getGia());

                psCT.setDouble(5, item.getThanhTien());

                psCT.executeUpdate();
            }

            conn.commit();

        } catch (Exception e) {

            e.printStackTrace();

            try {

                if (conn != null) {
                    conn.rollback();
                }

            } catch (SQLException ex) {

                ex.printStackTrace();

            }

        } finally {

            try {

                if (conn != null) {

                    conn.setAutoCommit(true);

                    conn.close();

                }

            } catch (SQLException e) {

                e.printStackTrace();

            }

        }

    }

}