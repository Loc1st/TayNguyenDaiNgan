package com.amthuchue.dao;

import com.amthuchue.model.DanhGia;
import com.amthuchue.util.DBConnection;

import java.sql.*;
import java.util.*;

public class DanhGiaDAO {

    private DanhGia map(ResultSet rs) throws SQLException {

        DanhGia dg = new DanhGia();

        dg.setMaDanhGia(rs.getInt("madanhgia"));
        dg.setMaSanPham(rs.getString("masanpham"));
        dg.setNguoiDungId(rs.getInt("nguoidung_id"));
        dg.setSoSao(rs.getInt("sosao"));
        dg.setNoiDung(rs.getString("noidung"));
        dg.setNgayTao(rs.getTimestamp("ngaytao"));

        try {
            dg.setHoTen(rs.getString("hoten"));
        } catch (Exception ignored) {
        }

        return dg;
    }

    // Danh sách đánh giá của sản phẩm
    public List<DanhGia> getBySanPham(String maSanPham) {

        List<DanhGia> list = new ArrayList<>();

        String sql = """
                SELECT dg.*, nd.hoten
                FROM danhgia dg
                JOIN nguoidung nd
                    ON dg.nguoidung_id = nd.uid
                WHERE dg.masanpham=?
                ORDER BY dg.ngaytao DESC
                """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, maSanPham);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                list.add(map(rs));

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return list;
    }

    // Trung bình sao + tổng đánh giá
    public Map<String, Object> thongKe(String maSanPham) {

        Map<String, Object> map = new HashMap<>();

        String sql = """
                SELECT
                AVG(sosao) tb,
                COUNT(*) tong
                FROM danhgia
                WHERE masanpham=?
                """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, maSanPham);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                map.put("tb", rs.getDouble("tb"));

                map.put("tong", rs.getInt("tong"));

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return map;
    }

    // Thêm đánh giá
    public boolean save(DanhGia dg) {

        String sql = """
        INSERT INTO danhgia
        (masanpham, nguoidung_id, sosao, noidung)
        VALUES (?, ?, ?, ?)
        """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, dg.getMaSanPham());
            ps.setInt(2, dg.getNguoiDungId());
            ps.setInt(3, dg.getSoSao());
            ps.setString(4, dg.getNoiDung());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

}